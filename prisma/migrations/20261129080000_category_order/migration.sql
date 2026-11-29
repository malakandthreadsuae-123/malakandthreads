-- Homepage "Shop by Category" order: Girls Wear, Shawls, Bags, Random Collection.
UPDATE `HomepageSection` SET `config` = '{"slugs":["womens-dresses","shawls","bags","random-collections"],"labels":{"womens-dresses":"Girls Wear","random-collections":"Random Collection"}}' WHERE `key` = 'categories';
