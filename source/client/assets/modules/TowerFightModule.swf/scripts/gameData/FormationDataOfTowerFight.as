package gameData
{
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.data.formation.FormationManager;
   
   public class FormationDataOfTowerFight
   {
      
      private var _formation:FormationData;
      
      private var _formationList:Vector.<FormationData>;
      
      private var formationHistoryOfSmallLevel:Object = {};
      
      public function FormationDataOfTowerFight()
      {
         super();
         this.createAllOwenFormation();
      }
      
      public function createAllOwenFormation() : void
      {
         var _loc4_:FormationData = null;
         var _loc5_:FormationData = null;
         this._formationList = new Vector.<FormationData>();
         var _loc1_:Array = MainData.getInstance().ownFormationsData.formationsList;
         var _loc2_:uint = _loc1_.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc1_[_loc3_];
            _loc5_ = FormationManager.getFormationBaseInfoByID(_loc4_.formationID);
            _loc5_.level = _loc4_.level;
            _loc5_.heroList = [0,0,0,0,0,0,0,0,0];
            this._formationList.push(_loc5_);
            _loc3_++;
         }
      }
      
      public function switchFormationTo(param1:uint) : void
      {
         var _loc2_:FormationData = this.indexFormation(param1);
         if(_loc2_ != null)
         {
            this._formation = _loc2_;
         }
      }
      
      public function indexFormation(param1:uint) : FormationData
      {
         var _loc2_:uint = this._formationList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._formationList[_loc3_].formationID == param1)
            {
               return this._formationList[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getForamtionNPCList() : Array
      {
         var _loc3_:int = 0;
         var _loc1_:Array = this._formation.heroList;
         var _loc2_:Array = [];
         if(_loc1_)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               if(_loc1_[_loc3_] != "" && _loc1_[_loc3_] != "0" && _loc1_[_loc3_] != 0)
               {
                  if(MainData.getInstance().groupData.indexHeroByid(_loc1_[_loc3_]) == null)
                  {
                     _loc2_.push(_loc1_[_loc3_]);
                  }
               }
               _loc3_++;
            }
         }
         return _loc2_;
      }
      
      public function getForamtionNPCPosition() : Array
      {
         var _loc3_:int = 0;
         var _loc1_:Array = this._formation.heroList;
         var _loc2_:Array = [];
         if(_loc1_)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               if(_loc1_[_loc3_] != "" && _loc1_[_loc3_] != "0" && _loc1_[_loc3_] != 0)
               {
                  if(MainData.getInstance().groupData.indexHeroByid(_loc1_[_loc3_]) == null)
                  {
                     _loc2_.push(_loc3_);
                  }
               }
               _loc3_++;
            }
         }
         return _loc2_;
      }
      
      public function setNullForamtion(param1:uint) : FormationData
      {
         this._formation = FormationManager.getFormationBaseInfoByID(param1);
         return this._formation;
      }
      
      public function setToMainFormation() : void
      {
         var _loc1_:int = int(MainData.getInstance().userData.cur_formation);
         this._formation = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc1_);
      }
      
      public function setToByid(param1:uint) : void
      {
         var _loc2_:FormationData = this.indexFormation(param1);
         if(_loc2_ != null)
         {
            this._formation = _loc2_;
         }
      }
      
      public function setTo(param1:FormationData) : void
      {
         this._formation = param1;
      }
      
      public function get currentFormationIDList() : Array
      {
         return this._formation.heroList;
      }
      
      public function get currentFormationdata() : FormationData
      {
         return this._formation;
      }
      
      public function set formation(param1:FormationData) : void
      {
         this._formation = param1;
      }
      
      public function get(param1:uint) : Array
      {
         return this.formationHistoryOfSmallLevel[param1];
      }
      
      public function hasHistory(param1:uint) : Boolean
      {
         return this.formationHistoryOfSmallLevel[param1] != null;
      }
      
      public function get formation() : FormationData
      {
         return this._formation;
      }
   }
}

