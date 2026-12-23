Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038800;
	b=r9qdM3i11C1Tke10dRYXgAXnhZchSl13TmfNBzlMxlN2aK1jw9yqxnWevUM59z4ChAAA
	 yFdr3gwdlG7y1Ess06udYDR0HXnDcA8HppNGibJsg5PGhLe+bcV3T3JXJIAUerU4stWNS
	 Ts7z3F6iRT5ue2ojZVC3iCgOpsj3nZkDfEaLrpN8lff4Q9FQMJI0Z1f/5U7o0hJ+LBVrg
	 mnchvpqhw5QW1k1Y7jeeK4XOG1iv//cp2vkH8OKX3FCfa/6tjxdNFKS2KV4kKHo0r3hcf
	 bUAMDtFBYNuvvj5xS/KEEz9ESInTiuKbfOnThNIqb3HPQ7CVpLFyXMnB6G1xeUi6zrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kjAPrKuLfAwIsqe8F5LgcDH+i+2koJGqPdByKuneF90=;
	b=Iia4l4WR7naPSADgKyib+eu7iUj2OsrK8HpGTi3G8gCCY03C6jg580NerWijjk6uGdgQ
	 VByKf3MpxrBlWZ+eckexfn+IqPOtpXMtWeJ2cTeBLO2LjcnECW+6WQhy9npoH2QhlGRWT
	 bpvzr3Nph7laofYXxXOU9ptA+FllLxp+fbjJIYVm5PSQuWo07mU8gpJ+puJ7k3JIiyCIG
	 zHEwpbO44t8iZOzmN2D6BtAzdLQBSHIOgbOvkscyQRwkO9O6KEpBAOTG7EcyGOXuEzfjT
	 Sn+nR3KVKhFTH+aOYUCKqBv2eWUzCAEgcGR2pgTqKTDvnylmfdUwNVgev4pd3onihpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="Ez7nAzM/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07090606A333
	for <printk@lists.linux.dev>; Wed, 23 Dec 2026 15:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07090606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ez7nAzM/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1781721f8f.1
        for <printk@lists.linux.dev>; Wed, 23 Dec 2026 07:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798038798; x=1798643598; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kjAPrKuLfAwIsqe8F5LgcDH+i+2koJGqPdByKuneF90=;
        b=Ez7nAzM/b006X1YL90KCViDq2WioB2FPRJ3kafLYNHVO5ay23Scw6Zca70dc1+j7jS
         JlJhFl0ZPksrF27M2Johj4yR6FD/48NS1Ms9wzND9LyvH6SrITgNMnTXwIz2FpRj/yEw
         6hru5Z2uvfV2BowdxV2YBRo6U2bKGnJ/1T+aFJWmh4SD0RqrpClWHhLJMaT2hXNTxowW
         x0WgyjP4n60Iw4PXxIWiTV/PZqFHX7q5jTcPLvumYUt3ochOw4W2azghZq23whFUZq56
         5F/WQNAvR2xTErDo3eKub16s+6y/jVgcW2hg5PGta42BseJMRLvJ/66+fOb+UY1VHy4q
         c+yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038798; x=1798643598;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kjAPrKuLfAwIsqe8F5LgcDH+i+2koJGqPdByKuneF90=;
        b=QRjg59HWrYbzuVN9T0r4XTSK1BhUJWQ8F8ulfqQmsSD9R/UBxZxOuE2IPGEaJXZi3k
         RnfYJrh8SBDQN+yCxVmIlCqKs9GP8uVKbPobsLoGuzEqIiK1C7BQZx9rTxIGxqMxFTo5
         5XU36xGA6/EhlZaLIbJK2FO6nZ3LV6S69HAKBntcG5S7b/HQlO5XA0fXiUSe/sUQMzyi
         RuwI4719IX7MypBK+oKDHUG1KmbLuallcv1t1d3ALHL5v286iRqZuk6VNd831QAPJV+T
         n7c68A7/U4pp6jXVVxbCmtyUF1qlpY60bimFg3sYY19sUskWXeOX5lkz4mHK+j3g47lM
         vpgQ==
X-Forwarded-Encrypted: i=1; AL+hErHg/rEiIFcaYT8P9lbO9ozFcDCdEteC8MVqWNEolJek5BRLx+2OhSfaoDj2BNjZBm+1BAXVBm4=@lists.linux.dev
X-Gm-Message-State: AB4q+uE2Jc8iyBLKVbxa7lZsNGaCV6BD3zQHV8BIes0gUgeXLe+70eKu
	gJU5lsED/d/7jjvnkmklhN/PTv+lj29+NKckT7+j0InBIwVejLweRFRCERelnyp5obA=
X-Gm-Gg: AZFdTZdIhbdwboQgivg/5BiaG89iVbRreSZrsAlddqDHHWrhaua/q0FuZVDGIiSHjTy
	Fq79eHxM1t215udchCkVqxBdaFDp2drHGMPttNqVSDwaQPr5rFP4xuEMVfKsFj+WzwaxuhF478u
	zMHyoVB44aJrJ52X8D+7jLSnvCpVA9wf6r2ceDQow4Lm51e67yGXF+DH/WgCKnsKrY0U3byDF5E
	GjQgplPTlY82OCk+Dh2XDAKNI+td4ux/o36OGvnIkwLqdsdydAh8JOSS/VmVir3fKT4f3fJDaSD
	LA9zaYVcl+1VzLOAb8QndPm6Tfafl3fiYjY0x2tGC6tL1R188RADZUHTHjhXR3h+uT7F7JOSlBo
	7QWVj5W7PHcxrPfGLLfpvFFXScMd7IPAMbUDuCOvEDKb555Jo49cCpiZHTSyR7RgkFQpj+6ax56
	wCYqi/9t+Lu4H9Yoo7fzdSn806gRvtOb9KIcZa/oCU85Z9lmoTHmjVj7k3y55n4SlS3Z/1d73YC
	k+FRoykat7BHSMar8sj0XajOqZ9t8X+7ip2WtrEfnrh+G3j6HtpbKqDYt63eifB6vvRRv9u0Y5x
	W+oaAqAZMMw+IU1+RYqNKUQfjGhCwRYncjVIh26UHD7crh82vM3t
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id ffacd0b85a97d-4f00e1d6275mr11131559f8f.48.1798038798422;
        Wed, 23 Dec 2026 07:13:18 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm4666131f8f.14.2026.12.23.07.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:13:18 -0800 (PST)
Date: Wed, 23 Dec 2026 16:13:12 +0100
From: Petr Mladek <pmladek@suse.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	John Ogness <john.ogness@linutronix.de>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Peter Zijlstra <peterz@infradead.org>, printk@lists.linux.dev,
	linux-kernel@vger.kernel.org, Kees Cook <kees@kernel.org>
Subject: Re: [GIT PULL] printk for 7.5
Message-ID: <ayvkYvMHUaXayMX8@pathway.suse.cz>
References: <ayqzfj2Z0jcme4Y4@pathway.suse.cz>
 <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>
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
In-Reply-To: <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>

Adding Kees into Cc.

On Tue 2026-12-22 10:21:16, Linus Torvalds wrote:
> On Tue, 22 Dec 2026 at 09:29, Petr Mladek <pmladek@suse.com> wrote:
> >
> > - Print hashed pointers when symbol names can't be found
> 
> This seems broken.
> 
> There's a reason we print symbols as hex: not doing it breask oops reports.
>
> The whole - and pretty much only - point of '%pS' and friends is for
> debugging. No normal messages should have them. So trying to hash them
> looks like complete bogosity to me.
>
> I'm dropping this pull request as nonsense until further explanation.

In reality, I see '%pS' and frieds used at nearly 800 locations, see

  $> git grep -e '".*%p[SsB]' --and --not -e "%%p"

And many of them look like reasonable debug, info, warning, or error
messages, for example:

arch/alpha/kernel/pci_iommu.c:  DBGA2("pci_unmap_single: sg [%llx,%zx] np %ld from %ps\n",
arch/alpha/kernel/pci_iommu.c:                 "get_free_pages failed from %ps\n",
arch/arm/lib/delay.c:           pr_err("Ignoring delay timer %ps, which has insufficient resolution of %lluns\n",
arch/s390/kernel/jump_label.c:  pr_emerg("Jump label code mismatch at %pS [%px]\n", ipc, ipc);
arch/x86/kernel/static_call.c:  pr_err("unexpected static_call insn opcode 0x%x at %pS\n", opcode, insn);
block/sed-opal.c:               pr_debug("Step %zu (%pS) failed with error %d: %s\n",
drivers/acpi/device_pm.c:                       acpi_handle_debug(handle, "Running %pS for %s\n",
drivers/acpi/pci_mcfg.c:                        dev_info(&root->device->dev, "MCFG quirk: ECAM at %pR for %pR with %ps\n",
drivers/base/component.c:       dev_dbg(adev->parent, "binding %s (ops %ps)\n",
drivers/base/component.c:               dev_info(adev->parent, "bound %s (ops %ps)\n",
drivers/base/component.c:                       dev_err(adev->parent, "failed to bind %s (ops %ps): %d\n",
drivers/block/floppy.c:         pr_info("do_floppy=%ps\n", do_floppy);
drivers/block/floppy.c:         pr_info("floppy_work.func=%ps\n", floppy_work.func);
drivers/gpu/drm/i915/gt/selftest_migrate.c:                             pr_err("%ps timed out, size: %u\n", fn, sz);
drivers/gpu/drm/i915/gt/selftest_migrate.c:                             pr_err("%ps failed, (%u != %u), offset: %zu\n",
drivers/gpu/drm/i915/intel_pcode.c:                     "warning: pcode (read from mbox %x) mailbox access failed for %ps: %d\n",
drivers/gpu/drm/i915/selftests/i915_active.c:   drm_printf(m, "active %ps:%ps\n", ref->active, ref->retire);
drivers/mmc/core/quirks.h:              dev_dbg(&card->dev, "calling %ps\n", f->vendor_fixup);
drivers/mtd/ubi/misc.c: pr_warn(UBI_NAME_STR "%d warning: %ps: %pV\n",

Also many seem to be procfs, sysfs, ... interfaces, e.g.:

git grep -e '".*%p[SsB]' --and --not -e "%%p" | grep seq_pr | grep -v trace_seq_pr 
arch/arm/mm/alignment.c:        seq_printf(m, "System:\t\t%lu (%pS)\n", ai_sys, ai_sys_last_pc);
drivers/block/drbd/drbd_debugfs.c:      seq_printf(m, "%u\t%d\t%s:%u\t%ps\n",
drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c:                      seq_printf(s, "IRQ=[%d, %d] count:%d cb:%ps\n",
fs/proc/base.c:                 seq_printf(m, "[<0>] %pB\n", (void *)entries[i]);
fs/proc/base.c:                         seq_printf(m, " %ps", (void *)bt);
fs/pstore/inode.c:      seq_printf(s, "CPU:%d ts:%llu %08lx  %08lx  %ps <- %pS\n",
kernel/fail_function.c: seq_printf(m, "%ps\n", attr->kp.addr);
kernel/irq/debugfs.c:   seq_printf(m, "handler:  %ps\n", desc->handle_irq);
kernel/kcsan/debugfs.c:         seq_printf(file, " %ps\n", (void *)report_filterlist.addrs[i]);
kernel/kprobes.c:               seq_printf(pi, "%px  %s  %pS ",
kernel/kprobes.c:               seq_printf(m, "0x%px-0x%px\t%ps\n", NULL, NULL,
...

Honestly, I am not a security specialist and I am not sure about
all the possible threats.

My understading is that people use "%p[SsB]" when they want to print
the caller without showing the entire backtrace.

IMHO, most users believe that they are not leaking addresses
with "%p[SsB]". But they do when:

    + CONFIG_CALLSYMS is disabled
    + the given address does not match any symbol in kallsyms database

And these are exactly the two situations where we changed
the fallback from %lx to %p.

Note that the hashing still can be disabled by
"no_hash_pointers" or "hash_pointers=never" parameters.


Background:

This all started with a locking problems when using "%pK" format
in atomic context, see
https://lore.kernel.org/all/20260608-restricted-pointers-final-v4-0-9a436615799e@linutronix.de/

Sebastian, suggested to avoid the complexity and finally get rid
of "%pK". It was mostly replaced by "0", see the commit
7c0ec6288b497fc ("net: Replace %pK output with 0"). But "%ps"
was also handy in one case, see the commit b98179a6e1948c87
("can: proc: remove pointers from CAN specific proc output").

During this exercize, Sebastian realized that "%p[SsB]" can
leak pointers in some situations and proposed the two changes.


Alternative:

If we really want to fallback to "%lx" in some situations, .e.g.
Oops, or any other panic situation then we should do it _only_
in these selected situations.

A solution might be to do so when "oops_in_progress" is set.
It was primary added as a hack for busting console-related
spin locks but it might fit here as well.

Anyway, I believe that "%p[SsB]" should fallback to "%p" by default
to prevent leaking addresses in non-panic situations.

Best Regards,
Petr
