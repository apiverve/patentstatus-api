declare module '@apiverve/patentstatus' {
  export interface patentstatusOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface patentstatusResponse {
    status: string;
    error: string | null;
    data: PatentStatusData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface PatentStatusData {
      patentNumber:            null | string;
      type:                    null | string;
      title:                   null | string;
      grantDate:               Date | null;
      filingDate:              Date | null;
      priorityDate:            null;
      status:                  null | string;
      inForce:                 boolean | null;
      expirationDate:          Date | null;
      expirationBasis:         null | string;
      termAdjustmentDays:      number | null;
      terminalDisclaimer:      boolean | null;
      maintenanceFeesRequired: boolean | null;
      feesPaid:                FeesPaid[];
      nextFeeDue:              null;
      lapsedOn:                null;
      events:                  Event[];
      dataAsOf:                DataAsOf;
  }
  
  interface DataAsOf {
      patents:         Date | null;
      maintenanceFees: Date | null;
  }
  
  interface Event {
      code:        null | string;
      date:        Date | null;
      description: null | string;
  }
  
  interface FeesPaid {
      feeYear: number | null;
      paidOn:  Date | null;
  }

  export default class patentstatusWrapper {
    constructor(options: patentstatusOptions);

    execute(callback: (error: any, data: patentstatusResponse | null) => void): Promise<patentstatusResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: patentstatusResponse | null) => void): Promise<patentstatusResponse>;
    execute(query?: Record<string, any>): Promise<patentstatusResponse>;
  }
}
