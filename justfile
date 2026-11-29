# Project task runner

# Core commands
install:
    bun install

dev:
    bun run dev

build:
    bun run build

lint:
    bun run lint

type-check:
    bun run type-check

# Git helpers
status:
    git status

commit message:
    git add -A && git commit -m "{{message}}"

push:
    git push

# Package development
dev-ui:
    cd packages/ui && bun run dev

# Remove build output. Rebuilt by the next build or dev run.
clean:
    rm -rf apps/*/.next apps/*/out packages/*/dist

# Also remove installed dependencies (frees the most space). Reinstall: just install
clean-all: clean
    rm -rf node_modules apps/*/node_modules packages/*/node_modules
