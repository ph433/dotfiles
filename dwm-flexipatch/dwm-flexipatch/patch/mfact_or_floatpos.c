static void
mfact_or_floatpos(const Arg *arg)
{
    const DualArg *d = (const DualArg *)arg->v;

    if (!selmon->sel || !d)
        return;

    if (selmon->sel->isfloating) {
        if (d->floatpos) {
            Arg pos_arg = { .v = d->floatpos };
            floatpos(&pos_arg);
        }
    } else {
        Arg mfact_arg = { .f = d->mfact };
        setmfact(&mfact_arg);
    }
}
