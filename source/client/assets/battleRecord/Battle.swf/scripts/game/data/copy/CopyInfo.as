package game.data.copy
{
   import flash.utils.Dictionary;
   import game.mvc.NoticeConst;
   import game.xmlParsers.copy.AbstractCopy;
   import game.xmlParsers.copy.Army;
   import game.xmlParsers.copy.Copy;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.CopyTeam;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class CopyInfo extends AbstractCopyInfo
   {
      
      public static const NEW_COPY_PRIZE:String = "newCopyPrize";
      
      private var _curGetStar:int;
      
      private var _prizeNum:int;
      
      private var _rpEnemyMap:Dictionary = new Dictionary();
      
      private var _rpEnemies:Array;
      
      private var _buriedCopyOpen:Boolean;
      
      private var _prize_ids:Array = [];
      
      public function CopyInfo(param1:Object)
      {
         super(param1);
      }
      
      public function set curGetStar(param1:int) : void
      {
         var _loc2_:int = Copy(this.copy).getBoxNumByScore(this._curGetStar);
         this._curGetStar = param1;
         var _loc3_:int = Copy(this.copy).getBoxNumByScore(this._curGetStar);
         if(_loc3_ > _loc2_)
         {
            Facade.getInstance().sendNotification(NoticeConst.NEW_COPY_PRIZE);
         }
      }
      
      public function get curGetStar() : int
      {
         return this._curGetStar;
      }
      
      public function get prizeNum() : int
      {
         return this._prizeNum;
      }
      
      public function set prizeNum(param1:int) : void
      {
         this._prizeNum = param1;
      }
      
      public function get rpEnemies() : Array
      {
         return this._rpEnemies;
      }
      
      private function hasRpEnemy(param1:uint) : Boolean
      {
         return this._rpEnemies.indexOf(param1) != -1;
      }
      
      override public function hasArmy(param1:uint) : Boolean
      {
         return Boolean(super.hasArmy(param1)) || this.hasRpEnemy(param1);
      }
      
      override public function get copy() : AbstractCopy
      {
         return CopyManager.getAbstractCopy(copyID);
      }
      
      public function get corps() : CopyTeam
      {
         return CopyManager.getCopyTeam(int(Copy(this.copy).corps));
      }
      
      override public function setProperData(param1:Object, param2:Boolean = false) : void
      {
         var _loc4_:String = null;
         super.setProperData(param1,param2);
         this._curGetStar = param1.copyInfo.score;
         this._prizeNum = param1.copyInfo.prized_num;
         var _loc3_:Object = param1.copyInfo.va_copy_info.prize_ids;
         for(_loc4_ in _loc3_)
         {
            if(this._prize_ids.indexOf(_loc4_) == -1)
            {
               this._prize_ids.push(_loc4_);
            }
         }
         this._rpEnemies = [];
         this.setRpEnemies(param1.rpEnemies);
      }
      
      public function setRpEnemies(param1:Object) : void
      {
         var _loc2_:String = null;
         if(!param1)
         {
            return;
         }
         if(param1 is Array && param1.length == 0)
         {
            return;
         }
         for(_loc2_ in param1)
         {
            this._rpEnemyMap[_loc2_] = param1[_loc2_];
            this._rpEnemies.push(param1[_loc2_]);
            $bornArmies.push(_loc2_);
         }
      }
      
      public function get buriedCopyOpen() : Boolean
      {
         var _loc1_:Boolean = this._buriedCopyOpen;
         if(this._buriedCopyOpen)
         {
            this._buriedCopyOpen = false;
            return _loc1_;
         }
         return this._buriedCopyOpen;
      }
      
      public function defeatArmy(param1:uint, param2:int) : int
      {
         var copy:Copy;
         var openCopyID:int = 0;
         var army:Army = null;
         var armyID:uint = param1;
         var appraisal:int = param2;
         var aID:String = armyID.toString();
         if(isNaN(_defeatMap[armyID]))
         {
            _defeatMap[armyID] = 1;
            openCopyID = CopyManager.getKeyArmyOpenCopyID(armyID);
            if(openCopyID)
            {
               this._buriedCopyOpen = true;
            }
         }
         else
         {
            ++_defeatMap[armyID];
         }
         if(isNaN(_appraisalMap[armyID]))
         {
            _appraisalMap[armyID] = MIN_APPRAISE;
         }
         _appraisalMap[armyID] = Math.min(_appraisalMap[armyID],appraisal);
         if(_defeatArmyIDs.indexOf(aID) == -1)
         {
            _defeatArmyIDs.push(aID);
         }
         try
         {
            army = CopyManager.getArmy(armyID);
         }
         catch(err:Error)
         {
            return 0;
         }
         if(_defeatArmyIDs.indexOf(aID) == -1)
         {
            $bornArmies.concat(army.nextViewArmies);
            $bornArmies.concat(army.nextViewCorps);
            if(passed)
            {
               _firstPass = true;
            }
         }
         if(openCopyID == 0)
         {
            return 0;
         }
         copy = CopyManager.getCopy(openCopyID);
         if(copy.taskNeed)
         {
            return 0;
         }
         return openCopyID;
      }
      
      override protected function getCopyBornArmies() : Array
      {
         return CopyManager.getAbstractCopy(copyID).armies;
      }
      
      public function get prize_ids() : Array
      {
         return this._prize_ids;
      }
      
      public function addNewPrizeID(param1:int) : void
      {
         if(this._prize_ids.indexOf(param1) == -1)
         {
            this._prize_ids.push(param1);
         }
      }
      
      override public function getBornList() : Array
      {
         var _loc1_:Array = super.getBornList();
         var _loc2_:int = int(Copy(this.copy).corps);
         if(Boolean(_loc2_) && !CopyManager.getCopyTeam(_loc2_).borned)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
   }
}

