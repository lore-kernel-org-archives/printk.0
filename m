Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258967;
	b=Ghn6Jisn52rC7rSipvnrRPmApn7zFyBRl51iHww2ljYcZ7ifZXYA8DeUZ+UkOfyNqiwx
	 jlYOkZENy+k8nqkgUk/jOt+bpaTD6U1iDOVGUsnScNhUP0AJT4GKcOaHQZyEMGz8PqTtN
	 zgGhhLlhRV/bER+A5Zh5s3WdRBP6f+bggMl/XWBCm1ZLmnbXg7VXD6t4HXDGmo8ov1mMz
	 b0JvqmAHycI3V0XXTn70RA5KXQwsOniFqbLeRrg7h2dhRCZqLIQIDkwo8xic47afJSfdX
	 BawG0hTuEs8Xz6w5df/S6/7fWWnkF9MbNXA9lL5V4UOFbtnT954nA5nr/vsrZlXoAmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MmBUvh9dgQzFbBAoXGk1zviSp3rJl4l0dJuokBK+EJo=;
	b=VSm1NuoUBWuVFshMrQyH0hd+Sfcjntx64L0RSgaz4qDcQ3CzZY1iDgAsfJyVLz6qV7ac
	 H+pxicLsgHwgmSUCjj+I6zTH6zivZktvzlbxA3cuA4vPVOCx6gYyN3fSrTcg4qaA61GzB
	 bBnLtu26CoNA6Dfl28ORxYB3AM5+8jam/x4ibm9+4swsnPtUFRdLM39FJcl5eK8s6vxur
	 W6rzMxAEp8mQM9dA92VReYNSqo3Gp/1IOnhywCnGiVYeH3AlHUEHzJnbSkNpSIh7UNZTD
	 hxTcoVUNnD8dzVGxz7Q2depf+IrMIIG4c4MjMuahrz7ZkGeyIK6AwWub7UudXva3WJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=czDznDrp;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5FD606A690
	for <printk@lists.linux.dev>; Mon, 14 Dec 2026 14:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F5FD606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=czDznDrp
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so29486975e9.2
        for <printk@lists.linux.dev>; Mon, 14 Dec 2026 06:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797258965; x=1797863765; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MmBUvh9dgQzFbBAoXGk1zviSp3rJl4l0dJuokBK+EJo=;
        b=czDznDrp9ZpocI91a5xQqVfNiBdinDrIxo3UdDjkSxjDGBKT3SClKtizZLQzaAiCbs
         lRVHw/Z8IvYt1U5DTCzMJKT7zpC2jA4dOJNwIUA/nGA8QOCEjCMel61hYFAJjexLBO67
         UDNQ5F3SwEg1xn/muiICM2Zg5c91GnNmXfW9hcWInPuRCVu00ePLqtkbSGA+TU6uFcSJ
         969VC9brzRvAuhS2kSLo1+e9tvOcv7+wPr8FQYJ2yjp+bqIS4YLwRtGf5EoP256ZJCrU
         0EES8sUQNb3BRyHeEbRQAHxQypPYp8GyYgaJsuiG6q4EK3PB+1P3MDrsdoEyO8rHd4cg
         cbmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258965; x=1797863765;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MmBUvh9dgQzFbBAoXGk1zviSp3rJl4l0dJuokBK+EJo=;
        b=qz7FeeavOw7tNx4XFqKBygkmDGeU2jdjiH/E4UdOSrgrw5VlBd1ZpJv2EJWb2fN1WF
         GzqiDDFZCitDSLD0M+0fHbE0Oi/T0MyG9IM9m1EOLcJqmeBe9qHReOgRFCQ5cM7gcifm
         AKuksXI451gXy1Ujp8m1KucWJRiCwUzjOe62f8lDh3VkOtz8vV0eL24BGU3yvAIkuAWG
         4rEfNvukpVwHg1sm8elr09xzt2/6GrqwO6qgaFHL2CLn2N2q2LQjlFO9fsJMqOrLLJxo
         esXcfvc90vcnHvQrJWU86UZpVEUbISnbJ7tPFaccX4BIrueVCmi5ipJNoA4VIzt68+zz
         p+Vg==
X-Forwarded-Encrypted: i=1; AL+hErG4uKzkx9baYWZW8kIYiNDGNYCWFhgSmLhjQJ472oVEj97sA5+EfyhFa6hM65aMsWXQFdzNvuY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8i40TLH8xi05mwGWfjPvYC0sNZqD63qcN22k2aDGFddzgOsc8I
	2bqdZtjEIOXOdIgJcSlQ5kxkvx16zfddVnyvLmeHZKlaSvud3zZDmChGff36jQD9Ar4=
X-Gm-Gg: AZFdTZdYS6Vnvkr/CVylQefZtfi1yRVUAFhNljHi1sfsBvbXl0qriIBZmYtcfH1PYyG
	JrGnXJAgZ+lbCOSo64n1bbYpXBaYPxlNTtos0cGPxtpY+0oKXmTxvZl5ttPKPsFjodfw/khteil
	fCfb4c09DPc236bEvND9uYgEvhX2sMhYI15DNn5i+/g3/s8jcvOMndIljZTnKk57zq/oXXuj6YP
	V0zGfT7KtCSA+7e1RZI+fjRxTAzjT4tC86OxBSeFz+7LyB6f06L0VoPJTzrn6S2tmTHvQWrKGhQ
	/imiaC+wQEMk0Xmf1fzr0ZEIFpSgdmEt35bE23U7+V2oF6XPIymuRmzlqrQVymBRKatNJe2f4wH
	oEOxFpzp15RYwn9xO1DhTZxhRCdqlW1zBO9RHfDUZOEdOX8CdITkqOzqfMJAnTfNo8IU9pKgpA8
	jVUss8DRaJ4HfptH2IJlUA+6hZXzJpsL8tvmjnPIrRQkZ1Xrg+2UJ2Oe+pAHudolUT3J0OZhxke
	7M08/pIPGkZmHU1OeWw+N4ae4nOZ/pPo7QFuEUlaJtDWrAy9FHcYyBV6eSdqN4jWyL20pj6haWl
	YknCZNJTSND4O2T4H1lOi21a+T5d4HI=
X-Received: by 2002:a05:600c:83c9:b0:4bc:8888:bef8 with SMTP id 5b1f17b1804b1-4bc88d50b55mr82268835e9.35.1797258965586;
        Mon, 14 Dec 2026 06:36:05 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm2791615e9.10.2026.12.14.06.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:36:05 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:03 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 06/18] printk: Introduce per-console loglevel support
Message-ID: <ax_-0yFytjSOwPhQ@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1ca260445f025f239da5e2991d44bbf5a7aa670b.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253281@kernel.org>
 <axtvr25gWQdwHibM@chrisdown.name>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axtvr25gWQdwHibM@chrisdown.name>

On Thu 2026-12-10 22:36:15, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Does returning LLS_LOCAL whenever con_level > 0 break callers that set
> >console_loglevel to CONSOLE_LOGLEVEL_SILENT to suppress console output?
> 
> It does for vkdb_printf(), which is the only place that does this. With
> LOGGING set in kdb, a legacy console with its own loglevel can print what
> kdb_msg_write() has just written to it a second time.
> 
> As far as I can see this already doesn't work for an nbcon console with a
> printer thread, because the thread prints the record after vkdb_printf()
> has put console_loglevel back.
> 
> Petr, John, I can think of two ways to handle it:
> 
> 1. Have console_effective_loglevel() use the global loglevel when it is
>    CONSOLE_LOGLEVEL_SILENT, so that 0 also silences a console with its own
>    loglevel. kdb then stays as it is and the same would then go for a 0
>    from loglevel=0 or kernel.printk.
> 
> 2. Leave this series as it is, and give kdb a way to store a record
>    without printing it, eg. a flag on the record like LOG_FORCE_CON. That
>    would cover the nbcon case as well, but it's a separate piece of work.

I personally prefer the 2nd solution. I would call the flag
"LOG_IGNORE_CON". I think that we could set it automatically:

--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -2548,6 +2548,10 @@ int vprintk_store(int facility, int level,
 	if (is_printk_force_console())
 		flags |= LOG_FORCE_CON;
 
+	/* kdb writes the messages to a console directly. */
+	if (kdb_printf_cpu >= 0)
+		flags |= LOG_IGNORE_CON;
+
 	if (is_printk_ignore_con_level())
 		flags |= LOG_IGNORE_PER_CON;

Note that I did the above change on top of this patchset.
You might need to rebase it for this patch.

Best Regards,
Petr
