// Snabbdom.res
type vnode
type vnodeData // opaque JS object we assemble ourselves
type snabbModule

@module("snabbdom") external h: (string, vnodeData, array<vnode>) => vnode = "h"
@module("snabbdom") external fragment: array<vnode> => vnode = "fragment"

@module("snabbdom") external classModule: snabbModule = "classModule"
@module("snabbdom") external propsModule: snabbModule = "propsModule"
@module("snabbdom") external attributesModule: snabbModule = "attributesModule"
@module("snabbdom") external styleModule: snabbModule = "styleModule"
@module("snabbdom") external eventListenersModule: snabbModule = "eventListenersModule"

// init(modules, domApi?, options?) → patch
// The returned patch takes (oldVnodeOrElement, newVnode). Snabbdom accepts a real
// Element as the first arg on the initial mount; we model it as `vnode` and coerce
// the container once, so the single shared patch value stays monomorphic.
type options = {experimental: {"fragments": bool}}
@module("snabbdom")
external init: (array<snabbModule>, @as(json`undefined`) _, options) => (vnode, vnode) => vnode = "init"
