/* SPDX-License-Identifier: GPL-2.0-only */

#ifndef __QCOM_Q6V5_UPD_H__
#define __QCOM_Q6V5_UPD_H__

#include <linux/kconfig.h>

struct rproc;

#if IS_REACHABLE(CONFIG_QCOM_Q6V5_UPD)
int q6v5_start_user_pd(struct rproc *rproc);
int q6v5_stop_user_pd(struct rproc *rproc);
#else
static inline int q6v5_start_user_pd(struct rproc *rproc)
{
	return 0;
}

static inline int q6v5_stop_user_pd(struct rproc *rproc)
{
	return 0;
}
#endif

#endif
