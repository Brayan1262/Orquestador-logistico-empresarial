-- Habilitar extensión UUID
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Tabla de Vehículos (Fleet)
CREATE TABLE vehicles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    tenant_id VARCHAR(50) NOT NULL,
    license_plate VARCHAR(20) NOT NULL,
    capacity NUMERIC(10, 2),
    status VARCHAR(20) DEFAULT 'AVAILABLE',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, license_plate)
);

-- Tabla de Pedidos (Orders)
CREATE TABLE orders (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    tenant_id VARCHAR(50) NOT NULL,
    customer_id VARCHAR(50) NOT NULL,
    vehicle_id UUID REFERENCES vehicles(id),
    pickup_address TEXT NOT NULL,
    dropoff_address TEXT NOT NULL,
    weight NUMERIC(10, 2),
    status VARCHAR(20) DEFAULT 'CREATED',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Índices de búsqueda y multi-tenancy
CREATE INDEX idx_vehicles_tenant ON vehicles(tenant_id);
CREATE INDEX idx_orders_tenant ON orders(tenant_id);

-- Habilitar Row-Level Security (RLS)
ALTER TABLE vehicles ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;

-- Ejemplo de política RLS para tenants
-- CREATE POLICY tenant_isolation_vehicles ON vehicles USING (tenant_id = current_setting('app.current_tenant'));
-- CREATE POLICY tenant_isolation_orders ON orders USING (tenant_id = current_setting('app.current_tenant'));
