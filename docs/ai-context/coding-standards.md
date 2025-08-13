# Coding Standards & Best Practices

This document defines the coding standards, patterns, and best practices that all AI agents and developers should follow when working on this project.

## General Principles

### Code Quality Standards
- **Readability First**: Write code that tells a story
- **Consistency**: Follow established patterns throughout the codebase
- **Simplicity**: Prefer simple solutions over clever ones
- **Maintainability**: Code should be easy to modify and extend
- **Performance**: Optimize for performance without sacrificing readability

### Documentation Requirements
- **Self-Documenting Code**: Use descriptive names and clear structure
- **JSDoc Comments**: Document public APIs and complex logic
- **README Files**: Each major module should have usage documentation
- **Architecture Decisions**: Document significant technical choices

## Language-Specific Standards

### TypeScript/JavaScript
```typescript
// Naming Conventions
const API_BASE_URL = 'https://api.example.com'; // SCREAMING_SNAKE_CASE for constants
const userName = 'john_doe'; // camelCase for variables
const UserService = class { }; // PascalCase for classes/types
const calculateTotalPrice = () => { }; // camelCase for functions

// Interface Definitions
interface User {
  id: string;
  name: string;
  email: string;
  createdAt: Date;
}

// Function Structure
async function fetchUserById(id: string): Promise<User | null> {
  try {
    const response = await apiClient.get(`/users/${id}`);
    return response.data;
  } catch (error) {
    logger.error('Failed to fetch user', { userId: id, error });
    return null;
  }
}

// Error Handling
class UserNotFoundError extends Error {
  constructor(userId: string) {
    super(`User not found: ${userId}`);
    this.name = 'UserNotFoundError';
  }
}
```

### File Organization
```typescript
// 1. External imports
import React from 'react';
import { Router } from 'express';

// 2. Internal absolute imports
import { UserService } from '@/services/UserService';
import { validateEmail } from '@/utils/validation';

// 3. Relative imports
import './Component.styles.css';

// 4. Type-only imports
import type { User, ApiResponse } from '@/types';
```

## Component Patterns

### React Component Structure
```typescript
// Props interface
interface UserCardProps {
  user: User;
  onEdit?: (user: User) => void;
  className?: string;
}

// Component implementation
export const UserCard: React.FC<UserCardProps> = ({ 
  user, 
  onEdit, 
  className 
}) => {
  // Hooks at the top
  const [isEditing, setIsEditing] = useState(false);
  
  // Event handlers
  const handleEditClick = useCallback(() => {
    setIsEditing(true);
    onEdit?.(user);
  }, [user, onEdit]);
  
  // Early returns for loading/error states
  if (!user) {
    return <div>User not found</div>;
  }
  
  // Main render
  return (
    <div className={clsx('user-card', className)}>
      <h3>{user.name}</h3>
      <p>{user.email}</p>
      <button onClick={handleEditClick}>Edit</button>
    </div>
  );
};
```

### Custom Hooks Pattern
```typescript
// Custom hook for API calls
export function useUser(userId: string) {
  const [user, setUser] = useState<User | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  
  useEffect(() => {
    let cancelled = false;
    
    async function fetchUser() {
      try {
        const userData = await UserService.fetchById(userId);
        if (!cancelled) {
          setUser(userData);
          setError(null);
        }
      } catch (err) {
        if (!cancelled) {
          setError(err instanceof Error ? err.message : 'Unknown error');
        }
      } finally {
        if (!cancelled) {
          setLoading(false);
        }
      }
    }
    
    fetchUser();
    
    return () => {
      cancelled = true;
    };
  }, [userId]);
  
  return { user, loading, error };
}
```

## Testing Standards

### Test Structure
```typescript
describe('UserService', () => {
  describe('fetchById', () => {
    it('should return user when user exists', async () => {
      // Arrange
      const userId = '123';
      const mockUser = { id: userId, name: 'John', email: 'john@example.com' };
      mockApiClient.get.mockResolvedValue({ data: mockUser });
      
      // Act
      const result = await UserService.fetchById(userId);
      
      // Assert
      expect(result).toEqual(mockUser);
      expect(mockApiClient.get).toHaveBeenCalledWith(`/users/${userId}`);
    });
    
    it('should return null when user not found', async () => {
      // Arrange
      const userId = '999';
      mockApiClient.get.mockRejectedValue(new Error('Not found'));
      
      // Act
      const result = await UserService.fetchById(userId);
      
      // Assert
      expect(result).toBeNull();
    });
  });
});
```

### Mock Patterns
```typescript
// Service mocks
jest.mock('@/services/UserService', () => ({
  UserService: {
    fetchById: jest.fn(),
    create: jest.fn(),
    update: jest.fn(),
  },
}));

// Component mocks
jest.mock('@/components/UserCard', () => ({
  UserCard: ({ user, onEdit }: any) => (
    <div data-testid="user-card" onClick={() => onEdit?.(user)}>
      {user.name}
    </div>
  ),
}));
```

## API Design Standards

### RESTful Conventions
```typescript
// Resource naming (plural nouns)
GET    /api/users           // List users
GET    /api/users/:id       // Get specific user
POST   /api/users           // Create user
PUT    /api/users/:id       // Update user (full)
PATCH  /api/users/:id       // Update user (partial)
DELETE /api/users/:id       // Delete user

// Nested resources
GET    /api/users/:id/posts // Get user's posts
POST   /api/users/:id/posts // Create post for user
```

### Response Formats
```typescript
// Success response
interface ApiResponse<T> {
  data: T;
  message?: string;
  timestamp: string;
}

// Error response
interface ApiError {
  error: {
    code: string;
    message: string;
    details?: any;
  };
  timestamp: string;
}

// Pagination
interface PaginatedResponse<T> {
  data: T[];
  pagination: {
    page: number;
    limit: number;
    total: number;
    hasNext: boolean;
    hasPrev: boolean;
  };
}
```

## Security Standards

### Input Validation
```typescript
// Validation schemas
const CreateUserSchema = z.object({
  name: z.string().min(1).max(100),
  email: z.string().email(),
  password: z.string().min(8).regex(/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)/),
});

// Sanitization
function sanitizeHtml(input: string): string {
  return DOMPurify.sanitize(input);
}
```

### Authentication Patterns
```typescript
// JWT verification middleware
async function authenticateToken(req: Request, res: Response, next: NextFunction) {
  const authHeader = req.headers['authorization'];
  const token = authHeader && authHeader.split(' ')[1];
  
  if (!token) {
    return res.sendStatus(401);
  }
  
  try {
    const user = await jwt.verify(token, process.env.JWT_SECRET!);
    req.user = user;
    next();
  } catch (error) {
    return res.sendStatus(403);
  }
}
```

## Performance Standards

### Code Optimization
```typescript
// Memoization for expensive calculations
const expensiveCalculation = useMemo(() => {
  return heavyComputation(data);
}, [data]);

// Callback memoization
const handleClick = useCallback((id: string) => {
  onItemClick(id);
}, [onItemClick]);

// Component memoization
const MemoizedComponent = React.memo(Component, (prevProps, nextProps) => {
  return prevProps.id === nextProps.id && prevProps.name === nextProps.name;
});
```

### Bundle Optimization
```typescript
// Dynamic imports for code splitting
const LazyComponent = React.lazy(() => import('./HeavyComponent'));

// Conditional imports
async function loadChartLibrary() {
  if (needsCharts) {
    const { Chart } = await import('chart.js');
    return Chart;
  }
}
```

## Error Handling Standards

### Error Types
```typescript
// Application-specific errors
export class ValidationError extends Error {
  constructor(public field: string, message: string) {
    super(message);
    this.name = 'ValidationError';
  }
}

export class NotFoundError extends Error {
  constructor(resource: string, id: string) {
    super(`${resource} not found: ${id}`);
    this.name = 'NotFoundError';
  }
}
```

### Global Error Handling
```typescript
// React Error Boundary
class ErrorBoundary extends React.Component<Props, State> {
  constructor(props: Props) {
    super(props);
    this.state = { hasError: false };
  }
  
  static getDerivedStateFromError(error: Error): State {
    return { hasError: true };
  }
  
  componentDidCatch(error: Error, errorInfo: React.ErrorInfo) {
    logger.error('Component error:', { error, errorInfo });
  }
  
  render() {
    if (this.state.hasError) {
      return <ErrorFallback />;
    }
    
    return this.props.children;
  }
}
```

These standards ensure consistent, maintainable, and secure code across the entire project.