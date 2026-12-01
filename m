Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114780;
	b=e52djKWvu19SnWHazRkx/wF4c/qFl1sUzIIrpZSRNkYJkbqKbUbNm+R9raW96zf6ttsw
	 0XDfgV22/JBT5yejWaKWA+QAOWLc/MFjuJWSN8BMOye4TLkWRxEXvDpyc09UuyLKmHeef
	 pMbSWec3TVtQarIxLm959diXwv74WTOypuskTIEMGF5ESkgWjDOpo7RUAV3UUZ/VL+SiZ
	 j0Yjw7MWetpx+7TJpoyfggh7lEnhcjVSZTCL4LKt0gKkNlaih5jM3cd3CAB8vRengrlkc
	 3LP1RGjYMQCf03Ts2ggi64W10R0YyyKuNkwA4iAe80dytxDAD5ubY0aEZOtgyp1kEDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DjgihRMrvCq5hD7jwcBhQcFEN9dd/FITyHwcHIUIeeM=;
	b=XCLp4dc3G8mm6wjSN4hdii7oaQ0qoV/kZcp21l+gfsHuGp5Zlsc8T5Rv4HgF1O4LeCNZ
	 gimQwTOVrCBkd+2bMSPuFrN3M1VBBYdDe7fs0CzH3zGNCOJWaxdF1Pq8+dqYqZdqSFwb8
	 Wsz0+jXJcJRI2vwl/TKC5YCR9xMIGTu44Vcrj5S2UdecJOLBGTQSYHEDox7bkHe2DsAHq
	 ZlyKo3oU6g+W/zYngP1aumE8sF77tgWqC/jXlXruGbPIMY3Pdq5/VhErZa+D1gCTaSmqu
	 8pW0AUY6yaFUulNzwjnEOmzH/1ymZthRs9+J1QUGEQ8fLy/FuefdrarY1t1N/Taqj2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=B+YSz05m;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C405606A32C
	for <printk@lists.linux.dev>; Tue,  1 Dec 2026 08:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C405606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=B+YSz05m
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so89090085e9.2
        for <printk@lists.linux.dev>; Tue, 01 Dec 2026 00:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796114778; x=1796719578; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DjgihRMrvCq5hD7jwcBhQcFEN9dd/FITyHwcHIUIeeM=;
        b=B+YSz05mQUTS70ZbdCcOA/5dSipedkHUxcDldXWwXRZlE/AZk3Qjt0NkZ63xeIkeBz
         uLRjKMF68j3iH7hDt8FfgXvenWTritAW65pCepyzkZd9tTrsHQo62byH48T4mYLYzfCj
         nCxRUTfRoIpSbAgc+wQLeUyMJnRK7A82qXUNoUKKMcVOZg6WryvKpdHY9LbV/umWsa51
         ljDTzc4c3sJxCdvvvugbV/m7ykGPuGoQVFq07FbcmIHGx4ZoXIEwbSBN3hsTW553yZKH
         7CnYG227qkUeCZAjmV2kQb/zmq4G84g4MiHfDV871yf1OopFlnRFz18j1yih+abZTpYJ
         YNZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114778; x=1796719578;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DjgihRMrvCq5hD7jwcBhQcFEN9dd/FITyHwcHIUIeeM=;
        b=aDACD9VUtpGjrWCetGWHOIDdgmUdLcA7+722vDZ17BzgZpNMGUztf0Tqxi/2b+SCNw
         fQUqK5pvTnd1XuduMBpEqSRrqP8ze+5x1DpSw7i4Ink8LUXGG4X0pmWL8RfYej7f9WDv
         lhB/J3fU4p9h3c0yBdYQaO6AA8xkXvaLIX7OqFy6YLYwNjikug0ODBEEYGj3Ey0EqwR7
         jCs/BA5lqrhAk4y21qhyJUHGvPqcdw0eRqvKcRpnnjrHtXrV/LToO3kw4hNVmOkhWodD
         xzktH5xJ/LjLiFORbAxUtGSti4C4rlse+I7a1AocHXLJOwMtZlNySZHq3z6+5qNQo1bn
         FlZw==
X-Forwarded-Encrypted: i=1; AL+hErEpEopL/tmjbzAE/QUcdTDNuhGDwugkTgmOBqKh7+Qkz1JFBePey6ikzWG3+Qc2rf/g0bJ4RRo=@lists.linux.dev
X-Gm-Message-State: APuU4Z+SgtlkpdCUGo3f6eW+GED/nd4XtCuffJATUHjpPGCLw50ukVsS
	6mArmCRcO4peYG4M5IpRICXmZ752JL1G2Y9kSRPBWXs451euWivy18Dsp9V6kaTvd74=
X-Gm-Gg: AZFdTZf0kjbmR0M1AiaJGusnRQvHcJFC1SwLPGzr9YvFDl/WEiOujuQWC4Fo1bN9bgW
	IfCvnoi5juBx1O7EXceNdsLxq9njSZRpbhA4PSyU6aVzamXgcbdnmL6fV3QRvsrDRMJB5PWKCfJ
	kAlxOcJ0r7UUPHVM2hpe33k92OWlcU3dlAmtkFE+tUFiDIEOyzRBr+KocahkEWsszI2yQ+A/1uw
	TyafVHRp4Dp4oYytOqao1tEfLYt7Tttxd74MXfnR0j9MOaquLoGgTo8wqZ6i5MWNPLewiZ/p2bG
	ZWrQfoTp5jFwcMoG9NgGOsBnMlLu/1wybr84z125eC5qrbCrLaVOn9QT+Toodmw5x4xd/8u23CQ
	UgXUOeLaxIKbcg3ofSRrR2tgChL9x/cAdvuky41b6rAI8NyMKVCL3rRa3D9FSWkP1lH8pfAnLr9
	fAGSIZIz9NHi0UEMH1I42u5Huh6/OJ/ZIF5Cn7kgdr/RKP2BX773em8WiPBAabJIPwHfWKfXrkm
	sTb9UZ6QjJjnZWykDU1AhHp04AuaNMsWCURL9ngelV8oLLG4mEOhL/ecPmerbCfzZjNp3x5FNFF
	enlz4/JmsDIoXfOTq77vgKUt82klQA==
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr672497225e9.26.1796114777637;
        Tue, 01 Dec 2026 00:46:17 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm311550445e9.0.2026.12.01.00.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:46:17 -0800 (PST)
Date: Tue, 1 Dec 2026 09:46:15 +0100
From: Petr Mladek <pmladek@suse.com>
To: Avi Weiss <thnkslprpt@gmail.com>
Cc: Chris Down <chris@chrisdown.name>,
	John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	printk@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] printk: Fix skipped entries after index iterator restart
Message-ID: <aw6JVxijVcjhchoZ@pathway.suse.cz>
References: <20261116085609.476250-2-thnkslprpt@gmail.com>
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
In-Reply-To: <20261116085609.476250-2-thnkslprpt@gmail.com>

On Mon 2026-11-16 10:56:10, Avi Weiss wrote:
> seq_read_iter() can advance the iterator before the next record
> fits in the read buffer. When iteration resumes, pi_start() calls
> pi_next() at the saved position and advances past the pending printk
> index entry. As a result, index reads can silently omit formats.
> 
> Return the entry corresponding to the saved position without
> advancing the iterator.
> 
> Fixes: 337015573718 ("printk: Userspace format indexing support")
> Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>

JFYI, the patch has been committed into printk/linux.git,
branch for-7.5-trivial.

Best Regards,
Petr
