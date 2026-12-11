Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014062;
	b=Z/JFVjW1KomXwRlNU+gnVyDB2v6RwTz9FTFPxlZgu+dMFY6k/Dq4KhOZ/GuI/ZoQj+r0
	 NpWNBPxn2b/CyWUjY/0qrlDELodDz0u/qDlvPKkGQiB4wn4NHv1uBNpOcVLwuGWXCeYBP
	 1FVn8tK5xt9v5sOdGJqaR/w/SPo0UG3Kr2eC+sCsoCFk+cahVLg7sFu/1k5HglY2QJ2gl
	 vRwLSctgWtQI2OplDpU+RoSliFXUNtyCkrS1J0cbJEcLfbLb9N0qZrpeTo6uGXeR0pzEA
	 gQhQkBUAllA+j6OncKJlaGnQQTymxzxqq88btid56h9eNo6YLJw8bU99EdXcMknn/rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=KvN4rHbRPIjHCEqiaZhfN86/BtNb+lTsDWICX47nHuA=;
	b=CwhpyV0qqYmFI/I9sgqXu63qqbRbxDPWJEm3Z2WWM8DwuBkziJ8GHYhGdQOSZmXghyN6
	 YRvmdKnGfIWj3gvtWSV5a/CePKQYunbMCH98exJeyuVN8atsuXS3U0KJuqOVcaTOeFAJ9
	 RtmhDpmMEr8OT3LeWqjskjORqy/lO7e8DRF91ZeygVX62G973C3kVDz30GzkMEkD0P7Z4
	 VODMoCmJzitoANzJ1wdnbx59ruTaySICRWis0S7ElreeCF1JDKWzTB/NgpBhc3bz44y6N
	 nIK7qobK0dr3lfgCCmen2l6hGR513dibP6DJaW9eueraSnCzYiGqrTRJ2erDS7cOl7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="M/Vh2zo7";
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF51606A6B5
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 18:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF51606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=M/Vh2zo7
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67bee1f693bso719058d50.1
        for <printk@lists.linux.dev>; Fri, 11 Dec 2026 10:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014061; x=1797618861; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KvN4rHbRPIjHCEqiaZhfN86/BtNb+lTsDWICX47nHuA=;
        b=M/Vh2zo7ZNDDD4GHiRqWkhjbC5HItBZMxQ1s1uFIAPXt8jzvOwqTC6omv5ccpFQqWG
         SElxKqNMvHslPKkVYfCW2rqDVndtGZywv/8/asXn9hYDKb7bMp7qx01dUutZxrUaH1pO
         qkKFWoWU9o7fuvdg34+JzsPHIAKMR+C5asI0c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014061; x=1797618861;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvN4rHbRPIjHCEqiaZhfN86/BtNb+lTsDWICX47nHuA=;
        b=k+4Z71Sw9MhB3wdi+g/C1+UxKQoVNPoNoReM8ESeDTC5kvQfRnjyrjBKCLdB+Hrr6g
         W4iJSGh3EPILQcC3sxoZ3KavviXBf7t6CHafv22oAIdNv1z2K56s3lYpkbooF5iddtQf
         vui7qAzvDL6nYJ18l46I5dR3nl6qshVoIbPVc7j6jMjZVq7bSCtqdbdCbgC8172Gx2nu
         NHpQJmNJVLrD5BqYHCte5wkT22qSOAe/e8sNwkdJrM2+RljKslzCvAHcln8nelxDPlFg
         NRXKw5QUTVgspEZC2a7GkNhFZgkKzEZdXj/iMi5HxaPcSNl6cJZIjhswDE+9JyquPgaC
         oULA==
X-Forwarded-Encrypted: i=1; AL+hErFhfVzIGBDXdy8VvxNwIxDwMFWIs6j9qGzFadesZFmO0gwOlvl5A8NXKgIXciPzUVTvcqMsaHg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEpp1+or+PGJNsfb07V0xEqf80OOEaXTFg5wRmCPiyNAvopLN2k
	a5GDcFsazwvPfjX6OslofDBOcI7niqcCMJvGPjCa3kGb8x9+GpGM2ZuN0xIDBpswREk=
X-Gm-Gg: AZFdTZcwek+dobxLtsbOcAEzrjV9FfDUicaNEsuMCeJmqRRl5bEU25HaJrKbgT60m9w
	pUjZG+W983q016Zm9cqkmTKsvf1mZFqM2Ke+qw1jztNGGXdVuLiAkB1lubnV6NIK4JD4jfwJucq
	8da4AiWV/1V+EFj2KjoDO+f3BPtwGLbie2Ncksradj9BAIrknR1K1qOAizYpaVr51eZBh09hpn6
	WqvWNbsyzwunt4gpiD23e4EDuwNDpFYVTCDxI3kov1l4AnN1T0vlKTcENugGIvlw79D/d7a2lS3
	IOA0WhhviBBhhlrOP90BjmN/tUUO1DnOzJ/Edi0c87YUweVvD06dKNRs/XH/WyAtWn/ZQ88Unmt
	0yvZBmhclgsbeu3Wtp29aOFpwTydEtmXj7mnTsbwoWafB8naxPFekCOTCYrrtVdX/tlH9Zv5Sa5
	/y+TO+lFtkwUi+FwuY6Zgovpe16mBdW9CoxR5NJKs1JYDcKlPXScBc2g8sMekBhLQNiVd4Uy3FF
	yDdg64JUUFI8eY626xpEeRPD9r8oZ4DcJBdIbuK3QMlwHG8BvRo+exk3cBdeK0nUQu0hiEG+jo+
	XLl8ax8+8e9aVALlgKVntcvRM/tkh7/mVjtCUkZxKZOfkwNWAC6+cnYTSBwjD/JVlCy5xLzIVQv
	uEYpCR+pwSNkOdYi/b32gLStBCPNvxlpQNhvjmSR+wEmBCPSmfjgMu+u+PRiiYBbgE3HuDL1Ess
	StCfA0UxdW6t1gzZcCKEuquLn21c5X3wsQKnDIecqV5ZLQaApO08OoooZqsK+pcn1lpSUXtteQO
	v6tGYQzbd7gW11TaG0=
X-Received: by 2002:a05:690e:191d:b0:680:39ea:8d15 with SMTP id 956f58d0204a3-680500aa12amr2330104d50.23.1797014061118;
        Fri, 11 Dec 2026 10:34:21 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b98dc3sm1573599d50.22.2026.12.11.10.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:20 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:18 -0500
From: Chris Down <chris@chrisdown.name>
To: John Ogness <john.ogness@linutronix.de>
Cc: Randy Dunlap <rdunlap@infradead.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Petr Mladek <pmladek@suse.com>, printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
In-Reply-To: <87o6asw4dr.fsf@jogness.linutronix.de>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
 <871p7pzbn8.fsf@jogness.linutronix.de>
 <6acc98a8-c73e-4a76-923f-8f6dc4a7bbe9@infradead.org>
 <87o6asw4dr.fsf@jogness.linutronix.de>
Message-ID: <axxCKnYrJEtQwOHe@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi John,

John Ogness writes:
>I would appreciate it if you could also fix this.

Sounds good, I will send v2 now with this and no earlyconsole.

Thanks!

Chris
