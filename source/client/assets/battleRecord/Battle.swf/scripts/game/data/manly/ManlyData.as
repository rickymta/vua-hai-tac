package game.data.manly
{
   import game.data.BindableData;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.manager.XmlManager;
   import game.net.NetConst;
   
   public class ManlyData extends BindableData
   {
      
      public var manlyGrade:int;
      
      public var manlyCurNum:int;
      
      public var propertyNumArr:Array = [];
      
      public var petsArr:Array = [];
      
      public var manlyRoleNumArr:Array = [];
      
      public var manlyProIdArr:Array = [];
      
      public var nextLvManlyNumArr:Array = [];
      
      public var nextLvManlyPidArr:Array = [];
      
      public var curTerridLv:int = 0;
      
      public var nextLv:int = this.curTerridLv + 1;
      
      public var christmasleftNum:int;
      
      public var oneManlyHeroArr:Array = [];
      
      public var twoManlyHeroArr:Array = [];
      
      public var afterOneManlyHeroArr:Array = [];
      
      public var afterTwoManlyHeroArr:Array = [];
      
      public var manlyLv:int;
      
      public function ManlyData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_HAKI_SENCE_LV;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         this.manlyLv = int(param1.scene_level);
         this.initOneTwoManlyArr();
      }
      
      public function proPertyValue(param1:int, param2:int) : int
      {
         var _loc4_:HeroDetailData = null;
         var _loc5_:* = undefined;
         var _loc6_:Object = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:* = undefined;
         var _loc3_:int = param1;
         if(MainData.getInstance().tavernData.hasHero(_loc3_))
         {
            _loc4_ = MainData.getInstance().tavernData.getHeroInfo(_loc3_);
         }
         else
         {
            if(!MainData.getInstance().groupData.hasHeroByHtid(_loc3_))
            {
               return 0;
            }
            _loc4_ = MainData.getInstance().groupData.indexHeroByHtid(_loc3_);
         }
         if(Boolean(_loc4_.hakiInfo) && _loc4_.hakiInfo.length != 0)
         {
            for(_loc5_ in _loc4_.hakiInfo)
            {
               _loc6_ = _loc4_.hakiInfo[_loc5_].property;
               _loc9_ = 0;
               for(_loc10_ in _loc6_)
               {
                  _loc7_ = int(_loc10_);
                  _loc8_ = int(_loc6_[_loc10_]);
                  if(_loc7_ == 1)
                  {
                     return _loc8_;
                  }
               }
            }
            return _loc9_;
         }
         return 0;
      }
      
      public function manlyRoleProValue(param1:int) : int
      {
         var _loc2_:int = 0;
         if(MainData.getInstance().groupData.available)
         {
            _loc2_ = MainData.getInstance().groupData.roleModle.territoryLv;
         }
         if(_loc2_ == 0)
         {
            return 0;
         }
         if(this.curTerridLv == MainData.getInstance().groupData.roleModle.territoryLv)
         {
            if(this.manlyProIdArr == null)
            {
               this.refreshManlyArr();
            }
         }
         else
         {
            this.refreshManlyArr();
         }
         var _loc3_:int = this.manlyProIdArr.indexOf(param1);
         if(_loc3_ != -1)
         {
            return this.manlyRoleNumArr[_loc3_];
         }
         return 0;
      }
      
      public function addValueRole(param1:int) : Number
      {
         var _loc2_:int = this.nextLvManlyPidArr.indexOf(param1);
         if(_loc2_ != -1)
         {
            return this.nextLvManlyNumArr[_loc2_];
         }
         return 0;
      }
      
      public function getNextLvArr() : void
      {
         var proNextStr:String = null;
         var proNextArr:Array = null;
         var i:int = 0;
         var curNextPidArr:Array = null;
         this.nextLvManlyNumArr = [];
         this.nextLvManlyPidArr = [];
         this.curTerridLv == MainData.getInstance().groupData.roleModle.territoryLv;
         this.nextLv = this.curTerridLv + 1;
         if(this.nextLv > XmlManager.domineerLeaderXml.children().length())
         {
            return;
         }
         proNextStr = XmlManager.domineerLeaderXml.children().(@id == nextLv).attribute("add_yulan");
         proNextArr = proNextStr.split(",");
         i = 0;
         while(i < proNextArr.length)
         {
            curNextPidArr = [];
            curNextPidArr = proNextArr[i].split("|");
            this.nextLvManlyPidArr.push(Number(curNextPidArr[0]));
            this.nextLvManlyNumArr.push(Number(curNextPidArr[1]));
            i++;
         }
      }
      
      public function refreshManlyArr() : void
      {
         var manlyLv:int = 0;
         var proStr:String = null;
         var proArr:Array = null;
         var i:int = 0;
         var curPidArr:Array = null;
         this.manlyRoleNumArr = [];
         this.manlyProIdArr = [];
         manlyLv = MainData.getInstance().groupData.roleModle.territoryLv;
         proStr = XmlManager.domineerLeaderXml.children().(@id == manlyLv).attribute("add_Property");
         proArr = proStr.split(",");
         i = 0;
         while(i < proArr.length)
         {
            curPidArr = [];
            curPidArr = proArr[i].split("|");
            this.manlyProIdArr.push(int(curPidArr[0]));
            this.manlyRoleNumArr.push(int(curPidArr[1]));
            i++;
         }
         this.curTerridLv = MainData.getInstance().groupData.roleModle.territoryLv;
      }
      
      private function initOneTwoManlyArr() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         this.oneManlyHeroArr = [];
         this.twoManlyHeroArr = [];
         var _loc1_:int = XmlManager.manlyHeroXML.children().length();
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = int(XmlManager.manlyHeroXML.children()[_loc2_].attribute("canupgrade"));
            _loc4_ = int(XmlManager.manlyHeroXML.children()[_loc2_].attribute("needHeroTid"));
            _loc5_ = int(XmlManager.manlyHeroXML.children()[_loc2_].attribute("afterTransferTid"));
            if(_loc3_ == 0)
            {
               this.oneManlyHeroArr.push(_loc4_);
               this.afterOneManlyHeroArr.push(_loc5_);
            }
            else if(_loc3_ == 1)
            {
               this.twoManlyHeroArr.push(_loc4_);
               this.afterTwoManlyHeroArr.push(_loc5_);
            }
            _loc2_++;
         }
      }
      
      public function judeOneManlyHero(param1:int) : Boolean
      {
         if(param1 == 0)
         {
            return false;
         }
         if(this.oneManlyHeroArr.length == 0)
         {
            this.initOneTwoManlyArr();
         }
         var _loc2_:int = this.oneManlyHeroArr.indexOf(param1);
         if(_loc2_ != -1)
         {
            return true;
         }
         return false;
      }
      
      public function judeTwoManlyHero(param1:int) : Boolean
      {
         if(param1 == 0)
         {
            return false;
         }
         if(this.twoManlyHeroArr.length == 0)
         {
            this.initOneTwoManlyArr();
         }
         var _loc2_:int = this.twoManlyHeroArr.indexOf(param1);
         if(_loc2_ != -1)
         {
            return true;
         }
         return false;
      }
      
      public function judeAfterOneManlyHero(param1:int) : Boolean
      {
         if(param1 == 0)
         {
            return false;
         }
         if(this.afterOneManlyHeroArr.length == 0)
         {
            this.initOneTwoManlyArr();
         }
         var _loc2_:int = this.afterOneManlyHeroArr.indexOf(param1);
         if(_loc2_ != -1)
         {
            return true;
         }
         return false;
      }
      
      public function judeHeroInPushTower(param1:int) : Boolean
      {
         var talentId:int;
         var curhtid:int = param1;
         if(curhtid == 0)
         {
            return false;
         }
         talentId = int(XmlManager.tuitu_hero.children().(@htid == curhtid).attribute("talentId"));
         if(talentId != 0)
         {
            return true;
         }
         return false;
      }
      
      public function judeAfterTwoManlyHero(param1:int) : Boolean
      {
         if(param1 == 0)
         {
            return false;
         }
         if(this.afterTwoManlyHeroArr.length == 0)
         {
            this.initOneTwoManlyArr();
         }
         var _loc2_:int = this.afterTwoManlyHeroArr.indexOf(param1);
         if(_loc2_ != -1)
         {
            return true;
         }
         return false;
      }
      
      public function strengthHeroWinStandOrAttack(param1:int) : int
      {
         var atkId:int = 0;
         var htid:int = param1;
         var curInt:int = 0;
         if(this.judeAfterTwoManlyHero(htid))
         {
            atkId = int(XmlManager.manlyHeroXML.children().(@afterTransferTid == htid).attribute("strmodel"));
            curInt = atkId;
         }
         return curInt;
      }
      
      public function judeHeroIsRageSkillModel(param1:int) : int
      {
         var atkId:int = 0;
         var htid:int = param1;
         var curInt:int = 0;
         if(this.judeAfterTwoManlyHero(htid))
         {
            atkId = int(XmlManager.manlyHeroXML.children().(@afterTransferTid == htid).attribute("atkmodel"));
            curInt = atkId;
         }
         return curInt;
      }
   }
}

