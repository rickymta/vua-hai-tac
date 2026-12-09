package controler.animation.ADT
{
   public class AttackADT implements IAttackADT
   {
      
      private var _attackData:Object;
      
      private var _fatal:Boolean;
      
      private const ACTOR_ID:String = "attacker";
      
      private const SKILL_ID:String = "action";
      
      private const UNDER_ATTACKERS:String = "arrReaction";
      
      private const RAGE_TAGE_NAME:String = "rage";
      
      private const BENCH_INFO:String = "arrBench";
      
      private const REBORN_INFO:String = "arrReborn";
      
      private var _buffInfo:BuffADT;
      
      public function AttackADT()
      {
         super();
      }
      
      public function set attackData(param1:Object) : void
      {
         this._attackData = param1;
         this._buffInfo = new BuffADT(this._attackData);
      }
      
      public function get round() : int
      {
         return this._attackData.round;
      }
      
      public function get fatal() : Boolean
      {
         return this._fatal;
      }
      
      public function get rage() : int
      {
         var _loc1_:int = 0;
         if(Boolean(this._attackData) && this._attackData.hasOwnProperty(this.RAGE_TAGE_NAME))
         {
            return int(this._attackData[this.RAGE_TAGE_NAME]);
         }
         return 0;
      }
      
      public function resetRage() : void
      {
         if(this._attackData[this.RAGE_TAGE_NAME])
         {
            delete this._attackData[this.RAGE_TAGE_NAME];
         }
      }
      
      public function get actorID() : uint
      {
         return uint(this._attackData[this.ACTOR_ID]);
      }
      
      public function get skillID() : uint
      {
         return uint(this._attackData[this.SKILL_ID]);
      }
      
      public function get hasSkill() : Boolean
      {
         return Boolean(this._attackData) && this._attackData.hasOwnProperty(this.SKILL_ID) && this._attackData[this.SKILL_ID] != 0;
      }
      
      public function get attackAction() : uint
      {
         return uint(0);
      }
      
      public function get buffInfo() : BuffADT
      {
         return this._buffInfo;
      }
      
      public function set fatal(param1:Boolean) : void
      {
         this._fatal = param1;
      }
      
      public function get underAttackers() : Array
      {
         return this._attackData[this.UNDER_ATTACKERS] as Array;
      }
      
      public function get targetId() : uint
      {
         if(this._attackData.hasOwnProperty("defender"))
         {
            return uint(this._attackData["defender"]);
         }
         return 0;
      }
      
      public function dispose() : void
      {
      }
      
      public function get benchInfoArr() : Array
      {
         if(Boolean(this._attackData) && this._attackData.hasOwnProperty(this.BENCH_INFO))
         {
            return this._attackData[this.BENCH_INFO];
         }
         return null;
      }
      
      public function get rebornInfoArr() : Array
      {
         if(Boolean(this._attackData) && this._attackData.hasOwnProperty(this.REBORN_INFO))
         {
            return this._attackData[this.REBORN_INFO];
         }
         return null;
      }
   }
}

