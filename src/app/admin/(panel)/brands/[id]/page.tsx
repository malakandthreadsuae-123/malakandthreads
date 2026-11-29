import { notFound } from "next/navigation";
import { pageAdmin } from "@/lib/admin-page";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { prisma } from "@/lib/db";
import { Card, NoAccess, PageHeader } from "@/components/admin/ui";
import { ResourceForm, type FieldDef } from "@/components/admin/forms";

export const metadata = { title: "Brand" };

const fields: FieldDef[] = [
  { name: "name", label: "Brand name", type: "text", required: true, half: true },
  { name: "slug", label: "URL slug", type: "text", half: true, help: "Leave blank to generate. Changing it creates a 301 redirect." },
  { name: "logo", label: "Logo", type: "image", half: true, help: "Optional. A PNG with a transparent background works best." },
  { name: "image", label: "Brand photo", type: "image", half: true, help: "Shown on the brand card on the homepage and Brands page (a tall/portrait photo looks best). If empty, the newest product photo of this brand is used." },
  { name: "showInHero", label: "Show in homepage hero (brand slider at the top of the homepage)", type: "checkbox" },
  { name: "heroImage", label: "Hero photo (optional)", type: "image", help: "A large, good-quality photo (at least 1200px). If empty, the brand photo above is used." },
  { name: "heroTagline", label: "Hero tagline (optional)", type: "text", max: 200, help: "One short line under the brand name, e.g. “Festive edit — embroidered chiffon & lawn”." },
  { name: "heroLink", label: "Hero button link (optional)", type: "text", help: "Leave empty to open this brand's page. Or e.g. /category/shawls or /sale." },
  { name: "description", label: "Description", type: "textarea", rows: 3, help: "Do not claim official partnership or authorisation unless it is verified." },
  { name: "notice", label: "Notice for customers (optional)", type: "textarea", rows: 2, max: 500, help: "Shown in a highlighted box on this brand's page and on every product of this brand — e.g. red tag / defect / exchange rules." },
  { name: "content", label: "SEO content (Markdown)", type: "markdown" },
  { name: "seoTitle", label: "SEO title", type: "text", max: 160 },
  { name: "seoDescription", label: "Meta description", type: "textarea", rows: 2, max: 320 },
  { name: "sortOrder", label: "Sort order", type: "number", half: true },
  { name: "isActive", label: "Active", type: "checkbox", half: true },
  { name: "isFeatured", label: "Show on homepage", type: "checkbox", half: true },
];

export default async function BrandEdit({ params }: { params: Promise<{ id: string }> }) {
  const admin = await pageAdmin(PERMISSIONS.BRANDS_WRITE);
  if (!admin) return <NoAccess />;
  const { id } = await params;
  const isNew = id === "new";
  const b = isNew ? null : await prisma.brand.findUnique({ where: { id } });
  if (!isNew && !b) notFound();
  return (
    <div>
      <PageHeader title={b ? b.name : "New brand"} back={{ href: "/admin/brands", label: "Brands" }} />
      <Card>
        <ResourceForm
          fields={fields}
          endpoint={isNew ? "/api/admin/brands" : `/api/admin/brands/${id}`}
          method={isNew ? "POST" : "PATCH"}
          redirectTo="/admin/brands"
          deleteEndpoint={isNew ? undefined : `/api/admin/brands/${id}`}
          initial={{
            name: b?.name ?? "", slug: b?.slug ?? "", logo: b?.logo ?? "", image: b?.image ?? "", description: b?.description ?? "", notice: b?.notice ?? "", content: b?.content ?? "",
            seoTitle: b?.seoTitle ?? "", seoDescription: b?.seoDescription ?? "", sortOrder: b?.sortOrder ?? 0, isActive: b?.isActive ?? true, isFeatured: b?.isFeatured ?? false, showInHero: b?.showInHero ?? false, heroImage: b?.heroImage ?? "", heroTagline: b?.heroTagline ?? "", heroLink: b?.heroLink ?? "",
          }}
        />
      </Card>
    </div>
  );
}
