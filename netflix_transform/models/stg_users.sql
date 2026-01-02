with source as (
    
    -- Instead of writing "FROM netflix_db.public.users", we use the variable.
    -- If the database name changes later, we only update sources.yml!
    select * from {{ source('netflix_raw', 'users') }}

),

renamed as (

    select
        user_id,
        email as user_email, -- Transformation: Renaming for clarity
        is_active,
        
        -- logical transformation: Turn boolean into text
        case 
            when is_active = true then 'Active'
            else 'Churned'
        end as subscription_status

    from source

)

select * from renamed