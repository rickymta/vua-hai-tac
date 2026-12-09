package copy.proxy
{
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.data.formation.FormationManager;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.Monstersquad;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class NPCFormationProxy extends Proxy
   {
      
      public static const NAME:String = "NPCFormationProxy";
      
      private var _cur_formation:int;
      
      private var _formationList:Array;
      
      public function NPCFormationProxy()
      {
         super(NAME);
      }
      
      public function get cur_formation() : int
      {
         return this._cur_formation;
      }
      
      public function set cur_formation(param1:int) : void
      {
         this._cur_formation = param1;
      }
      
      public function get formationList() : Array
      {
         return this._formationList;
      }
      
      public function set formationList(param1:Array) : void
      {
         var _loc3_:SquadFormationData = null;
         var _loc4_:Monstersquad = null;
         var _loc5_:FormationData = null;
         this._formationList && this._formationList.splice(0,this._formationList.length);
         this._formationList = [];
         var _loc2_:uint = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = new SquadFormationData();
            _loc4_ = CopyManager.getMonstersquad(param1[_loc2_]);
            _loc5_ = FormationManager.getFormationBaseInfoByID(_loc4_.formID);
            _loc5_.heroList = this.getMonsterList(_loc4_.monsterID);
            _loc5_.level = _loc4_.level;
            _loc3_.squadID = _loc4_.id;
            _loc3_.formation = _loc5_;
            this._formationList.push(_loc3_);
            _loc2_++;
         }
         this.cur_formation = this._formationList[0].squadID;
      }
      
      private function getMonsterList(param1:Array) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         var _loc5_:uint = 0;
         while(_loc5_ < _loc3_)
         {
            if(int(param1[_loc5_]) == 1 && _loc4_ == 0)
            {
               _loc2_.push(MainData.getInstance().groupData.roleModle.hid);
               _loc4_++;
            }
            else
            {
               _loc2_.push(int(param1[_loc5_]));
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      private function resetCanUsePosFun(param1:*, param2:int, param3:Array) : void
      {
         if(param1 == "1")
         {
            param3[param2] = "0";
         }
      }
      
      public function updateFormationBySquadID(param1:int, param2:Array) : void
      {
         var _loc4_:SquadFormationData = null;
         var _loc3_:uint = 0;
         while(_loc3_ < this.formationList.length)
         {
            _loc4_ = SquadFormationData(this.formationList[_loc3_]);
            if(_loc4_.squadID == param1)
            {
               _loc4_.formation.heroList = param2;
               break;
            }
            _loc3_++;
         }
      }
      
      public function getFormationDataBySquadID(param1:int) : FormationData
      {
         var _loc3_:SquadFormationData = null;
         var _loc2_:uint = 0;
         while(_loc2_ < this.formationList.length)
         {
            _loc3_ = SquadFormationData(this.formationList[_loc2_]);
            if(_loc3_.squadID == param1)
            {
               return _loc3_.formation;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function isFullBySquadID(param1:int) : Boolean
      {
         var _loc2_:int = int(this.getCanUsePosesBysquadID(param1).length);
         var _loc3_:int = int(this.getFormationAllHeroBySquadID(param1).length);
         return Boolean(_loc2_ == _loc3_);
      }
      
      public function getFormationAllHeroBySquadID(param1:int) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:Array = this.getFormationHeroTempIDListBySquadID(param1);
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(int(_loc3_[_loc4_]) > 0)
            {
               _loc2_.push(_loc4_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function getFormationHeroTempIDListBySquadID(param1:int) : Array
      {
         var _loc2_:Array = this.getFormationDataBySquadID(param1).heroList.slice();
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:Array = this.getNPCPosesBysquadID(param1);
         var _loc5_:uint = 0;
         while(_loc5_ < _loc3_)
         {
            if(_loc2_[_loc5_] == "1")
            {
               _loc2_[_loc5_] = "0";
            }
            if(_loc2_[_loc5_] != "0")
            {
               if(_loc4_.indexOf(_loc5_) == -1)
               {
                  _loc2_[_loc5_] = MainData.getInstance().groupData.getHeroDataByHeroID(_loc2_[_loc5_]).htid.toString();
               }
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      public function getCanUsePosesBysquadID(param1:int) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:Array = CopyManager.getMonstersquad(param1).monsterID;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_] != "0")
            {
               _loc2_.push(_loc4_.toString());
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function getNPCPosesBysquadID(param1:int) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:Array = CopyManager.getMonstersquad(param1).monsterID;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_] != "1" && _loc3_[_loc4_] != "0")
            {
               _loc2_.push(_loc4_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
   }
}

import game.data.formation.FormationData;

class SquadFormationData
{
   
   public var squadID:int;
   
   public var formation:FormationData;
   
   public function SquadFormationData()
   {
      super();
   }
}
