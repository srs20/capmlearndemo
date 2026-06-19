using my.bookshop as my from '../db/data-model';

using com.acc.customtype as custom from '../db/schema-ex3';

service CatalogService {
  entity Books as projection on my.Books;
}

service ProductService @(path:'/browse') {

    entity Products as projection on custom.ProductEntity;

    entity PharmaProducts as projection on custom.PharmProductEntity;

    entity Customers as projection on custom.CustomerEntity;

 }
