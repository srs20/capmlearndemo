using {acc.com.odataproj as my} from '../db/schema-2-ex2';

service BusinessPartnerService @(path: '/browsebusinesspartners') {

    entity Suppliers as
        projection on my.BusinessPartnerEntity

        excluding {

            createdAt,

            createdBy,

            deliveryCustomerName,

            deliveryCustomerAddress

        };

    entity Customers as
        projection on my.BusinessPartnerEntity {

            id                      as companyId,

            deliveryCustomerName    as companyName,

            deliveryCustomerAddress as companyHeadquarters

        };

}
