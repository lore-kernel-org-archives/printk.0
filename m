Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014058;
	b=snL9Kt3BtnX80fBSXvHn6MLVsfddUKr2z8zJSjqD/zUkzCTXvCUYknpo12tnAbiWrpUi
	 8PD91pyFY1Y1Zh0OJlHUiwIXuDFKypVLSdJwmbTIVmMZ5TPBzOooXeog7KgXZqlpPr5+w
	 K1vO3N1LwE3pem57iUl38x1uSbQpZxm//J8XxaVcXivN7cG3abV/187vcz20yu3OTGmEZ
	 A392kFdekZznrC8fH3vk6nknBtsChkeNI6s1U1OMqqml3iM9aAbKjjqFUlWfHio7DcO2I
	 2ZY4ouvEbj+gp67qhYB7stEM5UGhXwz3Z3AnRU+PGJQeFL50uaKQrPV4VRnO0gnPDRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=ex8TOa68e/HayWY9gdsBdkjW1vsjrVwYi6gqhUu1gEc=;
	b=Ib4jd+oyafPEYsG1XQCB8/aW41ghhnZ9DE/CC0KnZtetxqSdVmOO1TNVdBkTcvdFZvuo
	 cGSo41CROUNEBW0AadqWA75galT1lEd9kFTbvbAwDErwAgju0xhKjMazDFdc6441dx+UM
	 7Ws6g2hr33pCGMIQC04O4g10g7v1keqsOfPOAN0XXb64mBntYGicXi8gmvmYypt9veuWL
	 aCW4Inaw0KRB9nB7JwyxqAqcw9Ggv4lNkoRFh7+X1gbzoxOYbiQgDDQeRjCHFq4wX47O9
	 omFPQ8RoH5FNrLHJ8XaqZE0l34GzpwN3Ynzlyd/LqNf1hhevieUSA5cWCQHGP7BjfCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wNUo7iu3;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD77A606A338
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 18:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD77A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wNUo7iu3
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so9503547b3.2
        for <printk@lists.linux.dev>; Fri, 11 Dec 2026 10:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014057; x=1797618857; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ex8TOa68e/HayWY9gdsBdkjW1vsjrVwYi6gqhUu1gEc=;
        b=wNUo7iu3oh9cjQIMAfKsCRLrWG7sG5x1JpHpESJdzAj8L4rKZnOiqrCOFJVbb+6JD5
         m1LuQcK9NEk2At63sae3XeT5YoiAtXUBx0SMFLkOmPzFcGmTBdYrW1A0tyjbi5OSQeh4
         9qr24uBWZGlkXxbLqlrzluyWqTuIfUkWzHoLo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014057; x=1797618857;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ex8TOa68e/HayWY9gdsBdkjW1vsjrVwYi6gqhUu1gEc=;
        b=jYg8dZB0G1ZE/VMiBmtldUmUObBJjZ4zRWAMSo6/fSmy4dktRWLLWFwFiwAc51/tNp
         +Y43nqvibypAzw1NFWjbX//j//PLWrMazGZFEPyFtBylxXeUqmw9um8wgS4TNhTtqjnj
         OLkdh3K9EUzotdgQ2vaYZJq/ZH8ArMf2pFfX0O9O5Guh9Elo9hhwnewdUy6Qn8oKhRmf
         mUHoI1qFJygc1K62tmLRXLJWGcFLgEXZn9R30k0+HEXRMcSipyBb0opXsyQPTMr28t0N
         cxAKb5Zu1aghOMse2brPFA9ws0/sEWTLweY1Ib9bD6D32usothIG6L7AxyZ0Kx5iSLNx
         t9JQ==
X-Forwarded-Encrypted: i=1; AL+hErEDfhR0siZfju0lgQlZEnei8tDe3zc1FMPs/PIlVo+ZVkuyqWYrHLnV0E5sYkGveKsjsfb3+Ns=@lists.linux.dev
X-Gm-Message-State: AB4q+uFIrOjo42KSzzesq5lBDw9VNA5GK1/sHr1AkfQH8C682mGlmYH/
	OV8il+zSFobyrgWyfNsF8ECUBUEWRi8KAZllt/hWy+NW8at18+6Va1uJs5GoU9qIx2o=
X-Gm-Gg: AZFdTZfcmVIsYkKeSbNOMgdPiIhpYAMvloDjHOgUBoW8aDY904w6MR3a1XqrKdNQZrj
	8qahwp9rpbAKkpEUZtdlAhQS7S7mOgzsDunMyKYlIXoJZXJb9YaeOJODH6W9ACjsw6MngfVLYKD
	I0r8WD0uvhz3tnSih7p3BkfHdAITyjcwkUAWoCuwQXzCIUnpMg1ukq8jNiThiQi+rnaxhDhPYGQ
	E+Il/wrmUikoWcwik0B/NbkPtzhfFWaHvdH9P+vzPwBLCsL/TZz6A6DCL2c57G3JfrRu9fY9BMd
	EjHulvy+wL8fhbN4cUXNozDLKZ0ZoXPrQMqH4mXruQo7naSas6iP1Xe4OyM85a48BUG1nGBLbE9
	saein85aEixQ9LbbleJiegJoi8SCs0oQOL495YV9r9ZJ3VI5v94cbPkDm2usgPh/aC1PTduRbgK
	5C9Y26coEZjUGJQpqLAZwCG1hs50sGTpJPN06et3lCPrGZOAMDyG0Zob+IsmJEFBmXU5Ovvxj6X
	6C5lU4bIMerWCCYe/zAZ/+Sl5qUXOIN52jUPoW2Fq5gfRWHIASsNI3F/3r3KISXNAG5kFMNSeER
	ECXMs38DPv3VGtN4WGWmnTpuQChvqPaZUOmyqAPiWqH/hwePgaKmlhtf9l9oM+YXNVrfG2Gg6GQ
	9XyRawVHghy7fF0/dKxonP4UR/sap7unrhEhesaDIuQaaeR1m1FdwIAkpfYgFZtmzUtwewCLB4V
	6E1JkkVpyTRQHYTsOMsI0pifjvTlPtRR3TfnKsnr/GCgrQ1At45mw0lq2Hk2Cz87m2IXWROjhY2
	e3S0geeCOBXs1VICo0=
X-Received: by 2002:a05:690c:ec7:b0:8b4:dba5:f12c with SMTP id 00721157ae682-8b75ea9953emr21353627b3.28.1797014056744;
        Fri, 11 Dec 2026 10:34:16 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb959a9sm13793167b3.20.2026.12.11.10.34.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:16 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:14 -0500
Message-ID: <cover.1797013080.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
To: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org,
    Petr Mladek <pmladek@suse.com>,
    John Ogness <john.ogness@linutronix.de>,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>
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

Document the N flag in /proc/consoles, and while there, fix the example
output and the description of p, as John asked.

v2:

- Take the example from a boot without an early console, so ttyS0 keeps
  its p flag (John, Petr)
- Add a patch rewording the description of p (John, Randy)

v1: https://lore.kernel.org/r/5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name

Chris Down (2):
  docs: filesystems: proc: Document the nbcon flag in /proc/consoles
  docs: filesystems: proc: Clarify the p flag in /proc/consoles

 Documentation/filesystems/proc.rst | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

