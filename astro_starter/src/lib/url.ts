export function normalizePath(rawPath: string): string {
	let path = (rawPath ?? "").trim();
	if (!path) return "/";

	if (!path.startsWith("/")) path = `/${path}`;
	if (path !== "/" && path.endsWith("/")) path = path.slice(0, -1);
	return path;
}

export function stripLeadingSlash(path: string): string {
	return normalizePath(path).replace(/^\//, "");
}

