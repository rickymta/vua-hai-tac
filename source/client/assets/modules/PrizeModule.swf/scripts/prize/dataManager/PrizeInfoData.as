package prize.dataManager
{
   public class PrizeInfoData
   {
      
      private var _starNum:int;
      
      private var _prizeNum:int;
      
      private var _defeatArmyInfo:Object;
      
      private var _appraisalInfo:Object;
      
      private var _specialPrizeInfo:Object;
      
      public function PrizeInfoData()
      {
         super();
      }
      
      public function get starNum() : int
      {
         return this._starNum;
      }
      
      public function set starNum(param1:int) : void
      {
         this._starNum = param1;
      }
      
      public function get prizeNum() : int
      {
         return this._prizeNum;
      }
      
      public function set prizeNum(param1:int) : void
      {
         this._prizeNum = param1;
      }
      
      public function get defeatArmyInfo() : Object
      {
         return this._defeatArmyInfo;
      }
      
      public function set defeatArmyInfo(param1:Object) : void
      {
         this._defeatArmyInfo = param1;
      }
      
      public function get appraisalInfo() : Object
      {
         return this._appraisalInfo;
      }
      
      public function set appraisalInfo(param1:Object) : void
      {
         this._appraisalInfo = param1;
      }
      
      public function get specialPrizeInfo() : Object
      {
         return this._specialPrizeInfo;
      }
      
      public function set specialPrizeInfo(param1:Object) : void
      {
         this._specialPrizeInfo = param1;
      }
   }
}

