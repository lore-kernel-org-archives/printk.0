Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834250;
	b=d2hcjmQ75PUD4e7T5zcIu4twUqOMtvQ0Zc/MMWBM2cxGkN3ukt/bL2PDFTS0LDXYOXUG
	 8TC1eZ5/6J9vYxnHInT/E3AM9oLSwrihZTj05Wa4ePuebdbvhBl16L2h1P4rVMtE/jF+f
	 Dc0bN2z50LBJ6KtB43mTQ30s3Q9mx4g+AL7elt09p2OhHNChC5KH6cYnTkyfQyXVqCCjZ
	 ufS8wwOO7mOdswIeciKcVhNgbXiVxFoHi/Nc/KgATSyISpStObrd8VZe9VPvFFO7TdCHH
	 JxB0ZSbbgHn7W9maRjmUkQwu/QeRZkAQZFVCeSJZ90dBrOdVCu/bWb91tviWfvVKGmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HwuB9bH8NQqCcGIXJO59G4mK4MpkuZ9pSdckln4cEl8=;
	b=SX6DvnyBmYvoM1PcfXP7HN+9rWiOykQfK5EZTlvy4jbCb6zHxONw7G5N66D52/YzhpzE
	 QJnggM5/WzhNY5uxfWl4M33pbIEhdI1IMYmmxW41Y+JcW3Y3ELsTIayHTUyhzOXTVXu37
	 81HSmgbrhVDoT41B8NlHGVhsNrCDEyOWLD2qEOouivSPCQInTjR0JvVRZs4ImyGgt21/C
	 scwk4SM582fo+Z8+iV62Zq4/rzjN8xQ42JjGsNSB1XgLgYF7STVTVxXy3n7ThzGHFyvRh
	 z9g8+WDbC6DRnnbDjv7pxIpu2+FSk2Dsa/4VCq/hQNS/dzaMd094yhIHRkrcCKpBIbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LrUeXOng;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 024FC606A334
	for <printk@lists.linux.dev>; Wed,  9 Dec 2026 16:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 024FC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LrUeXOng
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso815526f8f.2
        for <printk@lists.linux.dev>; Wed, 09 Dec 2026 08:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796834248; x=1797439048; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HwuB9bH8NQqCcGIXJO59G4mK4MpkuZ9pSdckln4cEl8=;
        b=LrUeXOngzAd9b9J8IcmjQnvL4XaWNPla6tPBQHg7lB6dCA04rcK9H4dRVfppX+ppYM
         e1GfCXHo7irHh5RUUbk/bQd7MPQPsR4abxXklGVW+badTYQ8BbZV0SuDRfkuNDN9VhI9
         pBqAb2fIK9eA20UhqUY7FUYNxQubSuD1fCpcYknoPepu3hH2c2KJxJ4DuEKVnoa3+BZ0
         0O0EAUC2ecLIwvnHzpi2rUbtpUmpLB1pXj6ISa83uhuhhUVNJUZKmEPjNpw+0YoccY1I
         7LnoGItkKDUEHtPGo2+fW7pR+OHqA/DSl8qoUqimPnUc+Ljfr6FCmOcHyV212pyAO5Yt
         +RFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834248; x=1797439048;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwuB9bH8NQqCcGIXJO59G4mK4MpkuZ9pSdckln4cEl8=;
        b=MeA8JjK37iZfjMbjTIVjV/jH6ZpL3+wKqvm8llJuCCoQ1h6q4/WQmwul+InVbjsBjL
         l2os8bnGYV2vRBezLHsHecy9YDSmRSdiaTIdCUg85dOxOFSC5ltwWVTm7A3WWMjsLOQV
         gayhSzKNDh6WXtUdY1niFfn3mk2L0yTgM0wpun0REmk+JhH4S8DR1BRMODflUtNL1VN9
         BR7R/T94cVbA1+R0qRRrNVbgbfydtZ2au62O8DRrcp0n8fYxHocxzJTyB9LzOGj2B3Oy
         a/YoHbZyPOmoyu+mhjvq38B/iW6hYEr1gZ0I3dorYEQlsFHpDTCIfiAK/BP73So179wQ
         5EBQ==
X-Gm-Message-State: AB4q+uGsPQckgtaQgXyy0JPuNJA1BmtuE9ze3pXs8xzQuFT9uAj45cxP
	WJBnjPPpj1mlr5Nz7LJlO+7jTahdr5kvtgO2OVljmJ7X5O7bqBkmpfT4kJ9hqgbdkVs=
X-Gm-Gg: AZFdTZem2F0BspRAEsbX/W44PeH+1J995ecIZnJpBvZ+ZQNLKn8HApwsQgITJzEJ45l
	yJwrmXrwEc9DONWPX/T6E7k0u7x8YR3xAyWOXIWsxtkZFs1OWGamcV0zVgIDKr0y5VVea0sKu6Y
	5cwW8duzd/qx4IlKzDKPE2xBrp1k0uuxJKYQyf7FFlYFQ4Qpi/NO7JRA7zJ83TugT6u+uKqhzYK
	Qig5bn2b5RFcCHcc/D2xa71GhXAtT3tdzYOsa6BUOqEae9WiOxJge4GG5UHZT4DNbfzHAIPcfi0
	7FgEYrL3hcrFVZLnAUvZOqUiI/YCO4upEQR9GmJi2nzivwK5xQjWMdycqsbkSIhtgHMYbxLZe7e
	vQYPDcZK9UuJq805beZ0yjn9KYHqCewDfcpc9F7xQtsYe4gRoD28zEjDe5Yx9frwWzyubycCUoL
	efIaKZE58nf6DclV9wkXxjnNDgUAXjn9Sp8JR3hGtpHnB0EO7AileTWipgB9rnFmrBG0qQg9T0h
	5g92KZ992tZ5gsuCRaCYohhLZJpkfeJIBTYVLW5zwWKPFNMmPS7jRtvX6Oy1v01T4IvCgoZfbR6
	fZgdAQk5O1hx3OZ4tpWg
X-Received: by 2002:a05:6000:2902:b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4e0495f61edmr5350242f8f.21.1796834248073;
        Wed, 09 Dec 2026 08:37:28 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm7357827f8f.43.2026.12.09.08.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:37:27 -0800 (PST)
Date: Wed, 9 Dec 2026 17:37:17 +0100
From: Petr Mladek <pmladek@suse.com>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: printk@lists.linux.dev, John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v1] printk: clear saved_console_loglevel on
 /proc/sys/kernel/printk writes
Message-ID: <axmDvff6zyh0d4Bj@pathway>
References: <20261127071548.333115-1-xuanqiang.luo@linux.dev>
 <axhNCyVB6UzOxJe9@pathway.suse.cz>
 <12c516ca-d2a3-4ad5-9f55-addd7b5de5cd@linux.dev>
 <axlJaOx63VQDAkeM@pathway>
 <1933175c-dfe7-4bab-a867-4fb864842fca@linux.dev>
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
In-Reply-To: <1933175c-dfe7-4bab-a867-4fb864842fca@linux.dev>

On Wed 2026-12-09 22:13:23, Xuanqiang Luo wrote:
> > Right, these paths would need to clear force_minimum_loglevel as well.
> > 
> > In fact, these paths were buggy even before because they did not
> > reset saved_console_loglevel. They suffered by the same bug
> > which we try to fix by this patch.
> > 
> > > One more thing I noticed is a user-visible difference on reads: today,
> > > after dmesg -D, reading /proc/sys/kernel/printk shows
> > > minimum_console_loglevel as the first value (which also matches
> > > man 2 syslog). If we leave console_loglevel untouched, reads will keep
> > > showing the original value unless we also override the first field on
> > > reads in printk_sysctl_set_loglvl().
> > > 
> > > I'm honestly a bit unsure which way is better. Would you rather go with
> > > force_minimum_loglevel and handle those cases too, or stick with
> > > saved_console_loglevel and a spinlock?
> > 
> > I think about introducing a helper function:
> > 
> > /**
> >   * set_console_loglevel_force - update console_loglevel and prevent
> >   *	other limitations
> >   * @level: new console_loglevel value
> >   *
> >   * Use this function when the user clearly wants to set another
> >   * console_loglevel and remove existing limitations, e.g.
> >   * a temporary minimal loglevel.
> >   *
> >   * Note that ignore_loglevel always have a precedence.
> >   */
> > void set_console_loglevel_force(int level)
> > {
> > 	console_logevel = level;
> > 	force_minimum_loglevel = false;
> > }
> > 
> > We could use it in the sysctl, sysrq, and console_verbose() interface.
> 
> Yeah, introducing set_console_loglevel_force() sounds good to me. And
> you're right, fixing those paths together is much cleaner.
> 
> Just to make sure I have this right: in printk_sysctl_set_loglvl(),
> since proc_dointvec() already updates console_printk[] directly, I can
> just clear force_minimum_loglevel = false on a successful write, and
> call set_console_loglevel_force() from SYSLOG_ACTION_CONSOLE_LEVEL,
> sysrq, and console_verbose().

Sounds good.

> > In addition, console_loglevel is updated in:
> > 
> >    + kdb_show_stack(), kdb_dumpregs(): I would replace the
> > 	console_loglevel manipulation with
> > 	printk_force_console_enter()/exit(), like we already
> > 	do in __handle_sysrq(). I think that it actually better
> > 	handles the purpose.
> 
> I checked kdb_bt.c, kdb_main.c, and kdb_io.c, and replacing that with
> printk_force_console_enter() might break kdb logging. Both functions
> run with kdb_trap_printk++, so printk() already gets diverted in
> vprintk() into vkdb_printf() and printed via kdb_msg_write(). When kdb
> logging is enabled, vkdb_printf() intentionally sets console_loglevel
> to CONSOLE_LOGLEVEL_SILENT before calling printk() so it only records
> to the log buffer without printing to consoles again. If
> printk_force_console_enter() is active around it, vprintk_store() tags
> the record with LOG_FORCE_CON and bypasses CONSOLE_LOGLEVEL_SILENT. So
> I'm inclined to leave those two kdb paths as is.

Me too.

> >    + debug_kernel(), quiet_kernel(), loglevel(): I would keep it
> > 	as is because they just set some default during early boot.
> > 
> >    + vkdb_printf: I would keep it as is as well. The code just wants
> > 	to silent the console which is similar to
> > 	force_minimul_loglevel.
> > 
> >    + uv_nmi_dump_state(): Here we might need to clear/restore
> > 	force_minimul_loglevel. But honestly, I believe that
> > 	the console_loglevel manipulation does not have any
> > 	effect here because this code is called in NMI context
> > 	and the console handling is always deferred there,
> > 	see is_printk_legacy_deferred().
> > 
> > How does this sound, please?
> 
> Also, about reading /proc/sys/kernel/printk while dmesg -D
> (force_minimum_loglevel) is active: I'm leaning toward overriding the
> first field to minimum_console_loglevel on reads in
> printk_sysctl_set_loglvl() (passing a local copy to proc_dointvec()
> when force_minimum_loglevel is true). It's simple, keeps the existing
> userspace and man 2 syslog behavior, and avoids showing the old level
> when console logging is actually muted.

Sounds good to me.

> If those two points sound reasonable to you, I'll prepare v2 once the
> proc_dointvec() discussion with Joel settles.

Yes, please. And give Joel time to respond. All upstream maintainers
and reviewers are overloaded these because it is much easier to
generate new code using AI.

Best Regards,
Petr
