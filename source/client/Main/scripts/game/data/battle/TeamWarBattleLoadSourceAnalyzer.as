package game.data.battle
{
   import game.data.dressRoom.HeroImageDressADT;
   import game.data.group.HeroDataUtil;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.manager.UrlManager;
   
   public class TeamWarBattleLoadSourceAnalyzer
   {
      
      private var _data:Object;
      
      private var _roleidList:Array;
      
      private var skillList:Array;
      
      private var buffList:Array;
      
      private var _needLoadList:Array;
      
      private var _dress:PlayerDressListForBattle;
      
      private const TAG_SUB_SKILL:String = "arrChild";
      
      private const TAG_RECTION:String = "arrReaction";
      
      private const TAG_BUFF:String = "buffer";
      
      private const TAG_BUFF_ID:String = "bufferId";
      
      private var _rolehtidList:Array;
      
      public function TeamWarBattleLoadSourceAnalyzer()
      {
         super();
         this.reset();
      }
      
      public function reset() : void
      {
         this._data = {};
         this._roleidList = new Array();
         this.skillList = [];
         this.buffList = [];
         this._needLoadList = [];
      }
      
      public function getConfigList(param1:Object) : Array
      {
         var _loc5_:uint = 0;
         this._rolehtidList = [];
         var _loc2_:Array = [];
         var _loc3_:Array = param1.team1.arrHero;
         _loc3_ = _loc3_.concat(param1.team2.arrHero);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = uint(_loc3_[_loc4_].htid);
            if(this._rolehtidList.indexOf(_loc5_) < 0)
            {
               this._rolehtidList.push(_loc5_);
            }
            _loc4_++;
         }
         return UrlManager.getMonsterXmls(this._rolehtidList);
      }
      
      private function prase() : void
      {
         var _loc6_:String = null;
         var _loc10_:String = null;
         var _loc11_:uint = 0;
         var _loc1_:Array = this._data.team1.arrHero;
         _loc1_ = _loc1_.concat(this._data.team2.arrHero);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc10_ = this.getHeroModelId(_loc1_[_loc2_]);
            if(this.roleidList.indexOf(_loc10_) < 0)
            {
               this.roleidList.push(_loc10_);
            }
            _loc2_++;
         }
         var _loc3_:Array = this._data.battle;
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            this.praseSkill(_loc3_[_loc5_]);
            _loc5_++;
         }
         var _loc7_:int = 0;
         while(_loc7_ < this.buffList.length)
         {
            _loc11_ = uint(this.buffList[_loc7_]);
            _loc6_ = SkillAndBuffXMLManager.indexBuffClassName(_loc11_);
            if(_loc6_ != null && _loc6_ != "" && this._needLoadList.indexOf(_loc6_) < 0)
            {
               this._needLoadList.push(_loc6_);
            }
            _loc7_++;
         }
         _loc4_ = int(this._needLoadList.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc4_)
         {
            this._needLoadList[_loc8_] = UrlManager.getHeroModelSWF(this._needLoadList[_loc8_] + ".swf");
            _loc8_++;
         }
         _loc4_ = int(this.roleidList.length);
         var _loc9_:int = 0;
         while(_loc9_ < _loc4_)
         {
            this._needLoadList.push(UrlManager.getHeroModelSWF(this.roleidList[_loc9_] + "_small.swf"));
            _loc9_++;
         }
      }
      
      private function praseSkill(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:Array = [];
         if(param1.hasOwnProperty(this.TAG_BUFF))
         {
            _loc2_ = param1[this.TAG_BUFF] as Array;
            _loc3_ = int(_loc2_.length);
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc4_ = _loc2_[_loc5_][this.TAG_BUFF_ID];
               if(this.buffList.indexOf(_loc4_) < 0)
               {
                  this.buffList.push(_loc4_);
               }
               _loc5_++;
            }
         }
         if(param1.hasOwnProperty(this.TAG_RECTION))
         {
            _loc6_ = param1[this.TAG_RECTION] as Array;
            _loc7_ = 0;
            while(_loc7_ < _loc6_.length)
            {
               if(_loc6_[_loc7_].hasOwnProperty(this.TAG_BUFF))
               {
                  _loc2_ = _loc6_[_loc7_][this.TAG_BUFF] as Array;
                  _loc3_ = int(_loc2_.length);
                  _loc8_ = 0;
                  while(_loc8_ < _loc3_)
                  {
                     _loc4_ = _loc2_[_loc8_][this.TAG_BUFF_ID];
                     if(this.buffList.indexOf(_loc4_) < 0)
                     {
                        this.buffList.push(_loc4_);
                     }
                     _loc8_++;
                  }
               }
               _loc7_++;
            }
         }
      }
      
      private function getHeroModelId(param1:Object) : String
      {
         var _loc5_:String = null;
         var _loc7_:Object = null;
         var _loc8_:* = undefined;
         var _loc9_:String = null;
         var _loc2_:String = String(param1.htid);
         var _loc3_:String = String(param1.hid);
         var _loc4_:String = param1.htid;
         var _loc6_:RegExp = /^[A-Za-z]/;
         if(_loc6_.test(_loc4_))
         {
            _loc5_ = _loc4_;
            _loc4_ = HeroDataUtil.materialToHtid(_loc4_).toString();
         }
         else
         {
            _loc4_ = HeroDataUtil.getModelStringID(param1.htid,param1.hid);
            _loc5_ = HeroDataUtil.getHeroModelid(uint(_loc4_));
         }
         this._dress.ini(param1.dress);
         if(param1.imageDress)
         {
            _loc7_ = param1.imageDress;
            for(_loc8_ in _loc7_)
            {
               _loc9_ = HeroImageDressADT.getImageDressMaterial(_loc7_[_loc8_].template_id,param1.htid);
               if(_loc9_ != null && _loc9_ != "")
               {
                  _loc5_ = _loc9_;
               }
            }
         }
         return _loc5_;
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function set data(param1:Object) : void
      {
         this._data = param1;
         if(this._dress == null)
         {
            this._dress = new PlayerDressListForBattle();
         }
         this.prase();
      }
      
      public function get needLoadList() : Array
      {
         return this._needLoadList;
      }
      
      public function get roleidList() : Array
      {
         return this._roleidList;
      }
      
      public function get rolehtidList() : Array
      {
         return this._rolehtidList;
      }
   }
}

