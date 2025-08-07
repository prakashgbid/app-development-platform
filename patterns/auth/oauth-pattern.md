# OAuth Authentication Pattern

## Quick Implementation

```typescript
// 1. Install dependencies
npm install @supabase/supabase-js

// 2. Configure providers
const supabase = createClient(url, key)

// 3. Implement OAuth flow
export async function signInWithGoogle() {
  const { data, error } = await supabase.auth.signInWithOAuth({
    provider: 'google',
    options: {
      redirectTo: `${window.location.origin}/auth/callback`
    }
  })
}

// 4. Handle callback
export async function handleAuthCallback() {
  const { data: { session } } = await supabase.auth.getSession()
  if (session) {
    // User authenticated
    redirect('/dashboard')
  }
}
```

## AI Agent Instructions
When implementing OAuth:
1. Always use Supabase Auth for consistency
2. Support Google, GitHub, and Apple providers
3. Implement proper error handling
4. Add loading states during auth flow
5. Store user session in cookies for SSR
