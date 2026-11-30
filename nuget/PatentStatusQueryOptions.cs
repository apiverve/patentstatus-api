using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.PatentStatus
{
    /// <summary>
    /// Query options for the Patent Status API
    /// </summary>
    public class PatentStatusQueryOptions
    {
        /// <summary>
        /// US patent number, for example 9876543, US 9,876,543 B2 or D987654
        /// </summary>
        [JsonProperty("patent")]
        public string Patent { get; set; }
    }
}
