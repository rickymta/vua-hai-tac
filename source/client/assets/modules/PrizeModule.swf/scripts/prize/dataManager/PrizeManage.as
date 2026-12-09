package prize.dataManager
{
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.xmlParsers.copy.CopyManager;
   
   public class PrizeManage
   {
      
      private static var _instance:PrizeManage;
      
      private var _prizeXml:XMLList;
      
      private var _treasureBox:Array = [];
      
      private var _treasureBoxItem:Array = [];
      
      private var _evaluationInfo:Array = [];
      
      private var _challengeInfo:Array = [];
      
      private var _specialInfo:Array = [];
      
      public function PrizeManage()
      {
         super();
      }
      
      public static function get instance() : PrizeManage
      {
         return _instance = _instance || new PrizeManage();
      }
      
      public function hasPrizeCopyId() : Array
      {
         var _loc3_:XML = null;
         var _loc1_:XMLList = XmlManager.copyConf.copy;
         var _loc2_:Array = [];
         for each(_loc3_ in _loc1_)
         {
            if(_loc3_.@prizeId != "")
            {
               _loc2_.push(int(_loc3_.@id));
            }
         }
         return _loc2_;
      }
      
      public function getTreasureBoxInfo(param1:int) : Array
      {
         this._treasureBox.length = 0;
         var _loc2_:Array = CopyManager.getCopy(param1).bronzeBoxInfo;
         var _loc3_:Array = CopyManager.getCopy(param1).silverBoxInfo;
         var _loc4_:Array = CopyManager.getCopy(param1).goldBoxInfo;
         var _loc5_:Array = CopyManager.getCopy(param1).platinaBoxInfo;
         var _loc6_:Array = [_loc2_,_loc3_,_loc4_,_loc5_];
         var _loc7_:int = int(_loc6_.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            if(_loc6_[_loc8_].length != 0)
            {
               this._treasureBox.push({
                  "boxType":_loc8_ + 1,
                  "boxPrizeInfo":_loc6_[_loc8_]
               });
            }
            _loc8_++;
         }
         return this._treasureBox;
      }
      
      public function getBoxItem(param1:int) : Array
      {
         this._treasureBoxItem.length = 0;
         var _loc2_:Array = CopyManager.getCopy(param1).bronzeBoxItem;
         var _loc3_:Array = CopyManager.getCopy(param1).silverBoxItem;
         var _loc4_:Array = CopyManager.getCopy(param1).goldBoxItem;
         var _loc5_:Array = CopyManager.getCopy(param1).platinaBoxItem;
         this._treasureBoxItem.push(_loc2_,_loc3_,_loc4_,_loc5_);
         return this._treasureBoxItem;
      }
      
      public function getBoxScroesById(param1:int) : Array
      {
         return CopyManager.getCopy(param1).boxScores;
      }
      
      public function getPrizeMaxScroes(param1:int) : int
      {
         var _loc2_:Array = CopyManager.getCopy(param1).boxScores;
         return _loc2_[_loc2_.length - 1];
      }
      
      public function getBoxPrizeInfo(param1:int, param2:int) : BoxPrizeData
      {
         var _loc7_:Array = null;
         var _loc3_:Array = CopyManager.getCopy(param2).boxScores;
         var _loc4_:BoxPrizeData = new BoxPrizeData();
         _loc4_.needStar = _loc3_[param1];
         _loc4_.belly = 0;
         _loc4_.gold = 0;
         _loc4_.exp = 0;
         _loc4_.renown = 0;
         _loc4_.itemId = this._treasureBoxItem[param1];
         var _loc5_:int = int(this._treasureBox[param1].boxPrizeInfo.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = this._treasureBox[param1].boxPrizeInfo[_loc6_].split("|");
            switch(int(_loc7_[0]))
            {
               case 1:
                  _loc4_.belly += int(_loc7_[1]);
                  break;
               case 2:
                  _loc4_.gold += int(_loc7_[1]);
                  break;
               case 6:
                  _loc4_.exp += int(_loc7_[1]);
                  break;
               case 7:
                  _loc4_.renown += int(_loc7_[1]);
            }
            _loc6_++;
         }
         return _loc4_;
      }
      
      public function getCompleteTypeStar(param1:int) : int
      {
         return CopyManager.getCopy(param1).completeCopyScroes;
      }
      
      public function getPrizeTypeInfo(param1:int) : void
      {
         var prizeId:Array;
         var len:int;
         var i:int;
         var prizeType:XMLList = null;
         var armyName:String = null;
         var defeatEvaluStr:String = null;
         var heroName:String = null;
         var heroIconUrl:String = null;
         var copyId:int = param1;
         this._evaluationInfo.length = 0;
         this._challengeInfo.length = 0;
         this._specialInfo.length = 0;
         prizeId = CopyManager.getCopy(copyId).prizeId;
         len = int(prizeId.length);
         prizeType = null;
         i = 0;
         while(i < len)
         {
            prizeType = XmlManager.copyPrizeType.prize.(@prizeId == prizeId[i]);
            switch(int(prizeType.@type))
            {
               case 1:
                  armyName = "";
                  if(int(prizeType.@armyId) > 100000)
                  {
                     armyName = CopyManager.getCopyTeam(prizeType.@armyId).name;
                  }
                  else
                  {
                     armyName = CopyManager.getArmy(prizeType.@armyId).name;
                  }
                  defeatEvaluStr = this.getEvaluByNum(prizeType.@defeatEvalu);
                  this._evaluationInfo.push({
                     "armyId":prizeType.@armyId,
                     "armyName":armyName,
                     "defeatEvaluStr":defeatEvaluStr,
                     "defeatEvalu":prizeType.@defeatEvalu,
                     "scores":prizeType.@scores
                  });
                  break;
               case 2:
                  heroName = "";
                  heroIconUrl = "";
                  if(int(prizeType.@armyId) > 100000)
                  {
                     heroName = CopyManager.getCopyTeam(prizeType.@armyId).name;
                     heroIconUrl = UrlManager.getArmyGroupUrl(CopyManager.getCopyTeam(prizeType.@armyId).armyHeadImg);
                  }
                  else
                  {
                     heroName = CopyManager.getArmy(prizeType.@armyId).name;
                     heroIconUrl = UrlManager.getHeroUrl(CopyManager.getArmy(prizeType.@armyId).iconSmall);
                  }
                  this._challengeInfo.push({
                     "armyId":prizeType.@armyId,
                     "heroIconUrl":heroIconUrl,
                     "heroName":heroName,
                     "defeatNum":prizeType.@defeatNum,
                     "scores":prizeType.@scores
                  });
                  break;
               case 3:
                  this._specialInfo.push({
                     "prizeId":prizeType.@prizeId,
                     "specialDesc":prizeType.@specialTypeDesc,
                     "scores":prizeType.@scores
                  });
            }
            i++;
         }
      }
      
      private function getEvaluByNum(param1:int) : String
      {
         switch(param1)
         {
            case 1:
               return "SSS";
            case 2:
               return "SS";
            case 3:
               return "S";
            case 4:
               return "A";
            case 5:
               return "B";
            case 6:
               return "C";
            case 7:
               return "D";
            case 8:
               return "E";
            case 9:
               return "F";
            default:
               return null;
         }
      }
      
      public function getEvaluTypeInfo() : Array
      {
         return this._evaluationInfo;
      }
      
      public function getEvaluArmysId() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:int = int(this._evaluationInfo.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_.push(this._evaluationInfo[_loc3_].armyId);
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function getchallengeTypeInfo() : Array
      {
         return this._challengeInfo;
      }
      
      public function getChallengeArmysId() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:int = int(this._challengeInfo.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_.push(this._challengeInfo[_loc3_].armyId);
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function getspecialTypeInfo() : Array
      {
         return this._specialInfo;
      }
   }
}

