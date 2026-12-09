package game.data.battle
{
   import game.data.dressRoom.HeroImageDressADT;
   import game.data.group.HeroDataUtil;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.manager.UrlManager;
   import game.xmlParsers.battle.BattleConfigerXMLManager;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   
   public class BattleLoadSourceAnalyzer
   {
      
      public static const MUST:Array = [UrlManager.getBattleSoundPath("battleSound.swf"),UrlManager.getHeroModelSWF("heffect_8.swf"),UrlManager.getHeroModelSWF("meffect_37.swf"),UrlManager.getHeroModelSWF("meffect_38.swf"),UrlManager.getHeroModelSWF("battleShowEff.swf"),UrlManager.getHeroModelSWF("battle_baoqi.swf"),UrlManager.getHeroModelSWF("heffect_15.swf"),UrlManager.getHeroModelSWF("other.swf"),UrlManager.getHeroModelSWF("warScore.swf"),UrlManager.getHeroModelSWF("benchBorn.swf"),UrlManager.getHeroModelSWF("reborn.swf"),UrlManager.getHeroModelSWF("strongWorldBloodMC.swf"),"swfs/bag/equipmentEffect.swf","swfs/bag/elementItemEffect.swf"];
      
      public static const CHOOSE:Array = [UrlManager.getXmlUrl("battleBackGround"),UrlManager.getXmlUrl("roleModelConfig"),UrlManager.getXmlUrl("buffer"),UrlManager.getXmlUrl("skill"),UrlManager.getXmlUrl("heroes"),UrlManager.getXmlUrl("team"),UrlManager.getXmlUrl("army"),UrlManager.getXmlUrl("itemconfig"),UrlManager.getXmlUrl("monsters"),UrlManager.getXmlUrl("monsters_tmpl")];
      
      private var _data:Object;
      
      private var _roleidList:Array;
      
      private var _rolehtidList:Array;
      
      private var _skillList:Array;
      
      private var _buffList:Array;
      
      private var _needLoadList:Array;
      
      private var _allSkillAnimationName:Array;
      
      private var _dress:PlayerDressListForBattle;
      
      public var backGroundURL:String;
      
      public var roleModelConfig:Array;
      
      private const TAG_SUB_SKILL:String = "arrChild";
      
      private const TAG_RECTION:String = "arrReaction";
      
      private const TAG_BUFF:String = "buffer";
      
      private const TAG_BUFF_ID:String = "bufferId";
      
      private const TAG_BUFF_EN:String = "enBuffer";
      
      private const TAG_BUFF_DELETE:String = "deBuffer";
      
      private const TAG_BUFF_IM:String = "imBuffer";
      
      public function BattleLoadSourceAnalyzer()
      {
         super();
         this.reset();
         this._dress = new PlayerDressListForBattle();
      }
      
      private function praseData() : void
      {
         var _loc6_:String = null;
         var _loc12_:uint = 0;
         var _loc13_:String = null;
         var _loc14_:Object = null;
         var _loc15_:String = null;
         var _loc16_:uint = 0;
         var _loc17_:uint = 0;
         var _loc18_:String = null;
         if(this._data == null)
         {
            throw new Error("BattleLoadSourceAnalyzer 战斗数据为 null ::bug id : 2012-12-15 18:21:11");
         }
         if(this._data.team1 == null)
         {
            if(Config.clientDebug)
            {
               PopUpCenter.alertWin("战斗数据未包含team1");
            }
            throw new Error("战斗数据未包含team1 ::bug id : 2012-12-15 18:22:12");
         }
         if(this._data.team1.arrHero == null)
         {
            if(Config.clientDebug)
            {
               PopUpCenter.alertWin("战斗数据未包含team1.arrHero");
            }
            throw new Error("战斗数据未包含team1.arrHero ::bug id : 2012-12-15 18:22:25");
         }
         this._rolehtidList = [];
         var _loc1_:Array = this._data.team1.arrHero;
         _loc1_ = _loc1_.concat(this._data.team2.arrHero);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc12_ = uint(_loc1_[_loc2_].htid);
            if(this.rolehtidList.indexOf(_loc12_) < 0)
            {
               this.rolehtidList.push(_loc12_);
            }
            _loc13_ = this.getHeroModelId(_loc1_[_loc2_]);
            if(this.roleIdList.indexOf(_loc13_) < 0)
            {
               this.roleIdList.push(_loc13_);
            }
            _loc14_ = _loc1_[_loc2_];
            if(_loc14_.hasOwnProperty("master_haki_id") && _loc14_.master_haki_id > 0)
            {
               _loc15_ = HeroDataUtil.getRoleManlyEffect(_loc14_.master_haki_id);
               this.roleIdList.push(_loc15_);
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
         _loc4_ = int(this._skillList.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc4_)
         {
            _loc6_ = "";
            _loc16_ = uint(this._skillList[_loc7_]);
            _loc6_ = SkillAndBuffXMLManager.indexSkillHitName(_loc16_);
            if(_loc6_ != null && _loc6_ != "" && this._needLoadList.indexOf(_loc6_) < 0)
            {
               this._needLoadList.push(_loc6_);
               this._allSkillAnimationName.push(_loc6_);
            }
            _loc6_ = SkillAndBuffXMLManager.indexSkillAttackName(_loc16_);
            if(_loc6_ != null && _loc6_ != "" && this._needLoadList.indexOf(_loc6_) < 0)
            {
               this._needLoadList.push(_loc6_);
               this._allSkillAnimationName.push(_loc6_);
            }
            _loc6_ = SkillAndBuffXMLManager.indexSkillUnderHitName(_loc16_);
            if(_loc6_ != null && _loc6_ != "" && this._needLoadList.indexOf(_loc6_) < 0)
            {
               this._needLoadList.push(_loc6_);
               this._allSkillAnimationName.push(_loc6_);
            }
            _loc6_ = SkillAndBuffXMLManager.indexRemoteSkillActionName(_loc16_);
            if(_loc6_ != null && _loc6_ != "" && this._needLoadList.indexOf(_loc6_) < 0)
            {
               this._needLoadList.push(_loc6_);
               this._allSkillAnimationName.push(_loc6_);
            }
            _loc6_ = SkillAndBuffXMLManager.indexSkillFireUpEffectName(_loc16_);
            if(_loc6_ != null && _loc6_ != "" && this._needLoadList.indexOf(_loc6_) < 0)
            {
               this._needLoadList.push(_loc6_);
               this._allSkillAnimationName.push(_loc6_);
            }
            _loc7_++;
         }
         var _loc8_:int = 0;
         while(_loc8_ < this._buffList.length)
         {
            _loc17_ = uint(this._buffList[_loc8_]);
            _loc6_ = SkillAndBuffXMLManager.indexBuffAddEffectClassName(_loc17_);
            if(_loc6_ != null && _loc6_ != "" && this._needLoadList.indexOf(_loc6_) < 0)
            {
               this._needLoadList.push(_loc6_);
               this._allSkillAnimationName.push(_loc6_);
            }
            _loc6_ = SkillAndBuffXMLManager.indexBuffDamageClassName(_loc17_);
            if(_loc6_ != null && _loc6_ != "" && this._needLoadList.indexOf(_loc6_) < 0)
            {
               this._needLoadList.push(_loc6_);
               this._allSkillAnimationName.push(_loc6_);
            }
            _loc6_ = SkillAndBuffXMLManager.indexBuffClassName(_loc17_);
            if(_loc6_ != null && _loc6_ != "" && this._needLoadList.indexOf(_loc6_) < 0)
            {
               this._needLoadList.push(_loc6_);
               this._allSkillAnimationName.push(_loc6_);
            }
            _loc8_++;
         }
         _loc4_ = int(this._needLoadList.length);
         var _loc9_:int = 0;
         while(_loc9_ < _loc4_)
         {
            this._needLoadList[_loc9_] = UrlManager.getHeroModelSWF(this._needLoadList[_loc9_] + ".swf");
            _loc9_++;
         }
         _loc4_ = int(this.roleIdList.length);
         var _loc10_:int = 0;
         while(_loc10_ < _loc4_)
         {
            this._needLoadList.push(UrlManager.getHeroModelSWF(this.roleIdList[_loc10_] + ".swf"));
            this._needLoadList = this._needLoadList.concat(this.roleModelConfig);
            _loc10_++;
         }
         var _loc11_:int = int(this.data.bgId);
         if(_loc11_ >= 0)
         {
            _loc18_ = BattleConfigerXMLManager.getBackGroundPathByid(_loc11_);
            this.backGroundURL = UrlManager.getBattleBackGroundImgUrl(_loc18_);
            this._needLoadList.push(this.backGroundURL);
         }
      }
      
      private function praseSkill(param1:Object) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:String = param1.action;
         if(int(_loc2_) > 0 && this._skillList.indexOf(_loc2_) < 0)
         {
            this._skillList.push(_loc2_);
         }
         this.praseBuff(param1);
         if(param1.hasOwnProperty(this.TAG_RECTION))
         {
            _loc3_ = param1[this.TAG_RECTION] as Array;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               this.praseBuff(_loc3_[_loc4_]);
               _loc4_++;
            }
         }
         if(param1.hasOwnProperty(this.TAG_SUB_SKILL))
         {
            _loc5_ = int(param1[this.TAG_SUB_SKILL].length);
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               this.praseSkill(param1[this.TAG_SUB_SKILL][_loc6_]);
               _loc6_++;
            }
         }
      }
      
      private function praseBuff(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc2_:Array = [];
         var _loc5_:int = 0;
         if(param1.hasOwnProperty(this.TAG_BUFF))
         {
            _loc2_ = param1[this.TAG_BUFF] as Array;
            _loc3_ = int(_loc2_.length);
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc4_ = _loc2_[_loc5_][this.TAG_BUFF_ID];
               if(this._buffList.indexOf(_loc4_) < 0)
               {
                  this._buffList.push(_loc4_);
               }
               _loc5_++;
            }
         }
         if(param1.hasOwnProperty(this.TAG_BUFF_EN))
         {
            _loc2_ = param1[this.TAG_BUFF_EN] as Array;
            _loc3_ = int(_loc2_.length);
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc4_ = _loc2_[_loc5_];
               if(this._buffList.indexOf(_loc4_) < 0)
               {
                  this._buffList.push(_loc4_);
               }
               _loc5_++;
            }
         }
         if(param1.hasOwnProperty(this.TAG_BUFF_DELETE))
         {
            _loc2_ = param1[this.TAG_BUFF_DELETE] as Array;
            _loc3_ = int(_loc2_.length);
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc4_ = _loc2_[_loc5_];
               if(this._buffList.indexOf(_loc4_) < 0)
               {
                  this._buffList.push(_loc4_);
               }
               _loc5_++;
            }
         }
         if(param1.hasOwnProperty(this.TAG_BUFF_IM))
         {
            _loc2_ = param1[this.TAG_BUFF_IM] as Array;
            _loc3_ = int(_loc2_.length);
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc4_ = _loc2_[_loc5_];
               if(this._buffList.indexOf(_loc4_) < 0)
               {
                  this._buffList.push(_loc4_);
               }
               _loc5_++;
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
         if(this._data == null)
         {
            if(Config.clientDebug)
            {
               PopUpCenter.alertWin("战斗数据为空");
            }
            throw new Error("error code battle data is null ::bug id : 2012-12-15 18:21:42");
         }
         this.praseData();
      }
      
      public function reset() : void
      {
         this._data = {};
         this._roleidList = new Array();
         this.roleModelConfig = new Array();
         this._skillList = [];
         this._buffList = [];
         this._needLoadList = [];
         this._allSkillAnimationName = [];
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
            if(this.rolehtidList.indexOf(_loc5_) < 0)
            {
               this.rolehtidList.push(_loc5_);
            }
            _loc4_++;
         }
         return UrlManager.getMonsterXmls(this.rolehtidList);
      }
      
      public function get needLoadList() : Array
      {
         return this._needLoadList;
      }
      
      public function get battleModuleNeedLoadList() : Array
      {
         return this._needLoadList.concat(MUST);
      }
      
      public function get roleIdList() : Array
      {
         return this._roleidList;
      }
      
      public function get allSkillAnimationName() : Array
      {
         return this._allSkillAnimationName;
      }
      
      public function get rolehtidList() : Array
      {
         return this._rolehtidList;
      }
   }
}

