package game.data.spirit
{
   import flash.utils.Dictionary;
   import game.data.BindableData;
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.data.group.HeroDetailData;
   import game.manager.XmlManager;
   import game.net.NetConst;
   import mx.events.PropertyChangeEvent;
   
   public class SpiritGroupData extends BindableData
   {
      
      private var _uid:int;
      
      private var _cave_slots:int;
      
      private var _equip_elveid:int;
      
      private var _forest_slots:int;
      
      private var _gold_feed_date:Number;
      
      private var _gold_feed_times:int;
      
      private var _normal_feed_date:Number;
      
      private var _normal_feed_times:int;
      
      private var _elvesInfo:Object;
      
      private var _spiritList:Array;
      
      private var _status:int;
      
      private var _warehouse_slots:int;
      
      private var _curPet:SpiritData;
      
      private var _1335479020delPet:SpiritData;
      
      public var equipSpiritDic:Dictionary;
      
      public var curHeroSpritDataDic:Dictionary;
      
      public var curFightHeroData:HeroDetailData;
      
      public var preEquipSpiritId:int;
      
      public var spiritSkillAddDic:Dictionary;
      
      public var spiritHeroSkillDic:Dictionary;
      
      public var spiritHeroCurSpData:SpiritData;
      
      public function SpiritGroupData()
      {
         super();
         this._spiritList = [];
      }
      
      public function set uid(param1:int) : void
      {
         this._uid = param1;
      }
      
      public function set va_elvesinfo(param1:Object) : void
      {
         var key:String = null;
         var value:Object = param1;
         for(key in value)
         {
            try
            {
               this[key] = value[key];
            }
            catch(e:Error)
            {
               trace("该节点不存在");
            }
         }
      }
      
      public function get spiritList() : Array
      {
         return this._spiritList;
      }
      
      public function set spiritList(param1:Array) : void
      {
      }
      
      public function getForestSpiritList() : Array
      {
         return this.spiritList.filter(this.filterForestFun);
      }
      
      private function filterForestFun(param1:SpiritData, param2:int, param3:Array) : Boolean
      {
         return !param1.cave_status;
      }
      
      public function getHuntSpiritList() : Array
      {
         return this.spiritList.filter(this.filterHuntFun);
      }
      
      private function filterHuntFun(param1:SpiritData, param2:int, param3:Array) : Boolean
      {
         return param1.isHunting;
      }
      
      public function getCaveSpiritList() : Array
      {
         return this.spiritList.filter(this.filterCaveFun);
      }
      
      private function filterCaveFun(param1:SpiritData, param2:int, param3:Array) : Boolean
      {
         return param1.cave_status;
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_SPIRITINFO_GET;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var key:String = null;
         var value:Object = param1;
         for(key in value)
         {
            try
            {
               this[key] = value[key];
            }
            catch(e:Error)
            {
               trace("该节点不存在");
            }
         }
         this.curPet = this.getPetDataByPetID(this._equip_elveid.toString());
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat("cd_time","delPet");
      }
      
      public function addSpirit(param1:SpiritData) : void
      {
         if(!this.checkHasSpirit(param1.uid))
         {
            this.spiritList.push(param1);
         }
      }
      
      public function checkHasSpirit(param1:String) : Boolean
      {
         var _loc2_:int = int(this.spiritList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.spiritList[_loc3_].uid == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function removeSpirit(param1:SpiritData) : void
      {
         var _loc2_:int = this.spiritList.indexOf(param1);
         if(_loc2_ < 0)
         {
            return;
         }
         param1.dispose();
         this.spiritList.splice(_loc2_,1);
      }
      
      public function getPetDataByPetID(param1:String) : SpiritData
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.spiritList.length)
         {
            if(this.spiritList[_loc2_].uid == param1)
            {
               break;
            }
            _loc2_++;
         }
         return this.spiritList[_loc2_];
      }
      
      public function updateProtoData(param1:Object) : void
      {
         this.parseProtoData(param1);
      }
      
      public function getSpiritDataByTid(param1:String) : SpiritData
      {
         var _loc3_:SpiritData = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.spiritList.length)
         {
            _loc3_ = this.spiritList[_loc2_] as SpiritData;
            if(_loc3_.tid == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getSpiritDataByUid(param1:String) : SpiritData
      {
         var _loc3_:SpiritData = null;
         var _loc2_:int = 0;
         while(_loc2_ < this.spiritList.length)
         {
            _loc3_ = this.spiritList[_loc2_] as SpiritData;
            if(_loc3_.uid == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function spiritHeroNatureSkillAddData(param1:int, param2:HeroData) : int
      {
         var _loc3_:SpiritData = null;
         if(param2.elveInfo)
         {
            _loc3_ = this.getPetDataByPetID(param2.elveInfo.elveid);
            if(_loc3_ == null)
            {
               return 0;
            }
            this.spiritHeroSkillAddInit(_loc3_);
            if(this.spiritHeroSkillDic == null)
            {
               return 0;
            }
            if(this.spiritHeroSkillDic[param1])
            {
               return int(this.spiritHeroSkillDic[param1]);
            }
            return 0;
         }
         return 0;
      }
      
      private function spiritHeroSkillAddInit(param1:SpiritData) : void
      {
         var curId:String = null;
         var dataXml:XMLList = null;
         var skillId:String = null;
         var skillXmllist:XMLList = null;
         var curPropertyStr:String = null;
         var curArr:Array = null;
         var len:int = 0;
         var i:int = 0;
         var numPropertyArr:Array = null;
         var curSpiritData:SpiritData = param1;
         this.spiritHeroSkillDic = null;
         curId = curSpiritData.tid;
         dataXml = XmlManager.geniusXml.children().(@id == curId);
         skillId = dataXml.attribute("natural_skills_id");
         skillXmllist = XmlManager.geniusSkillXml.children().(@id == skillId);
         curPropertyStr = skillXmllist.attribute("property");
         curArr = curPropertyStr.split(",");
         len = int(curArr.length);
         i = 0;
         while(i < len)
         {
            numPropertyArr = String(curArr[i]).split("|");
            if(this.spiritHeroSkillDic == null)
            {
               this.spiritHeroSkillDic = new Dictionary();
            }
            this.spiritHeroSkillDic[int(numPropertyArr[0])] = int(numPropertyArr[1]);
            i++;
         }
      }
      
      public function spiritNatureSkillAddData(param1:int) : int
      {
         if(!MainData.getInstance().spiritGroupData.curPet)
         {
            return 0;
         }
         if(this.spiritSkillAddDic == null)
         {
            return 0;
         }
         if(this.spiritSkillAddDic[param1])
         {
            return int(this.spiritSkillAddDic[param1]);
         }
         return 0;
      }
      
      private function spiritSkillAddInit() : void
      {
         var curId:String;
         var dataXml:XMLList = null;
         var skillId:String = null;
         var skillXmllist:XMLList = null;
         var curPropertyStr:String = null;
         var curArr:Array = null;
         var len:int = 0;
         var i:int = 0;
         var numPropertyArr:Array = null;
         this.spiritSkillAddDic = null;
         if(!MainData.getInstance().spiritGroupData.curPet)
         {
            return;
         }
         curId = MainData.getInstance().spiritGroupData.curPet.tid;
         dataXml = XmlManager.geniusXml.children().(@id == curId);
         skillId = dataXml.attribute("natural_skills_id");
         skillXmllist = XmlManager.geniusSkillXml.children().(@id == skillId);
         curPropertyStr = skillXmllist.attribute("property");
         curArr = curPropertyStr.split(",");
         len = int(curArr.length);
         i = 0;
         while(i < len)
         {
            numPropertyArr = String(curArr[i]).split("|");
            if(this.spiritSkillAddDic == null)
            {
               this.spiritSkillAddDic = new Dictionary();
            }
            this.spiritSkillAddDic[int(numPropertyArr[0])] = int(numPropertyArr[1]);
            i++;
         }
      }
      
      public function otherHeroFightForceAddValue(param1:int, param2:HeroData) : int
      {
         var _loc3_:SpiritData = null;
         var _loc4_:String = null;
         if(Boolean(param2.elveInfo) && param2.elveInfo.hasOwnProperty("elveid"))
         {
            _loc3_ = this.getPetDataByPetID(param2.elveInfo.elveid);
            if(this.preEquipSpiritId == int(param2.elveInfo.elveid))
            {
               if(this.curHeroSpritDataDic == null)
               {
                  return 0;
               }
               _loc4_ = String(param1);
               if(this.curHeroSpritDataDic[param1])
               {
                  return int(this.curHeroSpritDataDic[param1]);
               }
               return 0;
            }
            this.curHeroSpritDataDic = null;
            this.preEquipSpiritId = int(param2.elveInfo.elveid);
            this.updataCurHeroData(_loc3_);
            if(this.curHeroSpritDataDic == null)
            {
               return 0;
            }
            _loc4_ = String(param1);
            if(this.curHeroSpritDataDic[param1])
            {
               return int(this.curHeroSpritDataDic[param1]);
            }
            return 0;
         }
         return 0;
      }
      
      private function updataCurHeroData(param1:SpiritData) : void
      {
         var genxmlList:XMLList;
         var basePropertyStr:String = null;
         var baseProArr:Array = null;
         var growStr:String = null;
         var extraStr:String = null;
         var extraArr:Array = null;
         var extraIdArr:Array = null;
         var maxPropNum:int = 0;
         var t:int = 0;
         var curSpritData:SpiritData = param1;
         var extraPlab:Function = function(param1:int, param2:Array):void
         {
            var curId:int = 0;
            var curPropid:int = 0;
            var proAddValue:int = 0;
            var maxNum:int = param1;
            var idArr:Array = param2;
            var curMaxNum:int = maxNum + 1;
            var propIdArr:Array = idArr;
            var y:int = 0;
            while(y < curMaxNum)
            {
               curId = int(propIdArr[y]);
               curPropid = int(XmlManager.genius_extra_propertyXml.children().(@id == curId).attribute("affix_id"));
               proAddValue = int(XmlManager.genius_extra_propertyXml.children().(@id == curId).attribute("affix_num"));
               if(curHeroSpritDataDic[curPropid])
               {
                  curHeroSpritDataDic[curPropid] = int(curHeroSpritDataDic[curPropid]) + proAddValue;
               }
               else
               {
                  curHeroSpritDataDic[curPropid] = int(proAddValue);
               }
               y++;
            }
         };
         if(!curSpritData)
         {
            return;
         }
         genxmlList = XmlManager.geniusXml.children().(@id == curSpritData.id);
         basePropertyStr = genxmlList.attribute("base_property");
         baseProArr = basePropertyStr.split("|");
         growStr = genxmlList.attribute("grow_property");
         if(this.curHeroSpritDataDic == null)
         {
            this.curHeroSpritDataDic = new Dictionary();
         }
         if(this.curHeroSpritDataDic[baseProArr[0]])
         {
            this.curHeroSpritDataDic[baseProArr[0]] += int(baseProArr[1]) + int(growStr) * (curSpritData.level - 1);
         }
         else
         {
            this.curHeroSpritDataDic[baseProArr[0]] = int(baseProArr[1]) + int(growStr) * (curSpritData.level - 1);
         }
         extraStr = genxmlList.attribute("extra_pro_need_level");
         extraArr = extraStr.split("|");
         extraIdArr = String(genxmlList.attribute("extra_property_num")).split("|");
         maxPropNum = 0;
         if(curSpritData.level < int(extraArr[0]))
         {
            maxPropNum = 0;
         }
         else if(curSpritData.level >= int(extraArr[extraArr.length - 1]))
         {
            maxPropNum = extraArr.length - 1;
            extraPlab(maxPropNum,extraIdArr);
         }
         else
         {
            t = 0;
            while(t < extraArr.length - 1)
            {
               if(curSpritData.level >= extraArr[t] && curSpritData.level < extraArr[t + 1])
               {
                  maxPropNum = t;
                  break;
               }
               t++;
            }
            extraPlab(maxPropNum,extraIdArr);
         }
      }
      
      public function spiritFightForceAddValue(param1:int) : int
      {
         if(!MainData.getInstance().spiritGroupData.curPet)
         {
            return 0;
         }
         if(this.equipSpiritDic == null)
         {
            return 0;
         }
         var _loc2_:String = String(param1);
         if(this.equipSpiritDic[param1])
         {
            return int(this.equipSpiritDic[param1]);
         }
         return 0;
      }
      
      public function setSpiritDidcValue() : void
      {
         var curData:SpiritData;
         var genxmlList:XMLList;
         var basePropertyStr:String = null;
         var baseProArr:Array = null;
         var growStr:String = null;
         var extraStr:String = null;
         var extraArr:Array = null;
         var extraIdArr:Array = null;
         var maxPropNum:int = 0;
         var t:int = 0;
         var extraPlab:Function = function(param1:int, param2:Array):void
         {
            var curId:int = 0;
            var curPropid:int = 0;
            var proAddValue:int = 0;
            var maxNum:int = param1;
            var idArr:Array = param2;
            var curMaxNum:int = maxNum + 1;
            var propIdArr:Array = idArr;
            var y:int = 0;
            while(y < curMaxNum)
            {
               curId = int(propIdArr[y]);
               curPropid = int(XmlManager.genius_extra_propertyXml.children().(@id == curId).attribute("affix_id"));
               proAddValue = int(XmlManager.genius_extra_propertyXml.children().(@id == curId).attribute("affix_num"));
               if(equipSpiritDic[curPropid])
               {
                  equipSpiritDic[curPropid] = int(equipSpiritDic[curPropid]) + proAddValue;
               }
               else
               {
                  equipSpiritDic[curPropid] = int(proAddValue);
               }
               y++;
            }
         };
         if(this.equipSpiritDic != null)
         {
            this.equipSpiritDic = null;
         }
         if(!MainData.getInstance().spiritGroupData.curPet)
         {
            return;
         }
         curData = MainData.getInstance().spiritGroupData.curPet;
         genxmlList = XmlManager.geniusXml.children().(@id == curData.id);
         basePropertyStr = genxmlList.attribute("base_property");
         baseProArr = basePropertyStr.split("|");
         growStr = genxmlList.attribute("grow_property");
         if(this.equipSpiritDic == null)
         {
            this.equipSpiritDic = new Dictionary();
         }
         if(this.equipSpiritDic[baseProArr[0]])
         {
            this.equipSpiritDic[baseProArr[0]] += int(baseProArr[1]) + int(growStr) * (curData.level - 1);
         }
         else
         {
            this.equipSpiritDic[baseProArr[0]] = int(baseProArr[1]) + int(growStr) * (curData.level - 1);
         }
         extraStr = genxmlList.attribute("extra_pro_need_level");
         extraArr = extraStr.split("|");
         extraIdArr = String(genxmlList.attribute("extra_property_num")).split("|");
         maxPropNum = 0;
         if(curData.level < int(extraArr[0]))
         {
            maxPropNum = 0;
         }
         else if(curData.level >= int(extraArr[extraArr.length - 1]))
         {
            maxPropNum = extraArr.length - 1;
            extraPlab(maxPropNum,extraIdArr);
         }
         else
         {
            t = 0;
            while(t < extraArr.length - 1)
            {
               if(curData.level >= extraArr[t] && curData.level < extraArr[t + 1])
               {
                  maxPropNum = t;
                  break;
               }
               t++;
            }
            extraPlab(maxPropNum,extraIdArr);
         }
      }
      
      public function getTrainingPetNum() : int
      {
         return 0;
      }
      
      public function get forest_slots() : int
      {
         return this._forest_slots;
      }
      
      public function set forest_slots(param1:int) : void
      {
         this._forest_slots = param1;
      }
      
      public function get cave_slots() : int
      {
         return this._cave_slots;
      }
      
      public function set cave_slots(param1:int) : void
      {
         this._cave_slots = param1;
      }
      
      public function get equip_elveid() : int
      {
         return this._equip_elveid;
      }
      
      public function set equip_elveid(param1:int) : void
      {
         this._equip_elveid = param1;
         this.curPet = this.getPetDataByPetID(param1.toString());
      }
      
      public function get gold_feed_date() : Number
      {
         return this._gold_feed_date;
      }
      
      public function set gold_feed_date(param1:Number) : void
      {
         this._gold_feed_date = param1;
      }
      
      public function get gold_feed_times() : int
      {
         return this._gold_feed_times;
      }
      
      public function set gold_feed_times(param1:int) : void
      {
         this._gold_feed_times = param1;
      }
      
      public function get normal_feed_date() : Number
      {
         return this._normal_feed_date;
      }
      
      public function set normal_feed_date(param1:Number) : void
      {
         this._normal_feed_date = param1;
      }
      
      public function get normal_feed_times() : int
      {
         return this._normal_feed_times;
      }
      
      public function set normal_feed_times(param1:int) : void
      {
         this._normal_feed_times = param1;
      }
      
      public function get elvesInfo() : Object
      {
         return this._elvesInfo;
      }
      
      public function set elvesInfo(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:Object = null;
         var _loc4_:XML = null;
         var _loc5_:SpiritData = null;
         this.clearSpiritList();
         this._elvesInfo = param1;
         for(_loc2_ in this._elvesInfo)
         {
            _loc3_ = this._elvesInfo[_loc2_];
            _loc4_ = SpiritManager.instance.getSpiritXml(String(_loc3_.elveTid));
            if(_loc4_)
            {
               _loc5_ = new SpiritData(_loc2_,_loc4_,_loc3_);
               this.addSpirit(_loc5_);
            }
         }
      }
      
      public function clearSpiritList() : void
      {
         var _loc1_:SpiritData = null;
         for each(_loc1_ in this.spiritList)
         {
            _loc1_.dispose();
         }
         this.spiritList.length = 0;
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [16];
      }
      
      public function set status(param1:int) : void
      {
         this._status = param1;
      }
      
      public function get warehouse_slots() : int
      {
         return this._warehouse_slots;
      }
      
      public function set warehouse_slots(param1:int) : void
      {
         this._warehouse_slots = param1;
      }
      
      public function get curPet() : SpiritData
      {
         return this._curPet;
      }
      
      public function set curPet(param1:SpiritData) : void
      {
         this._curPet = param1;
         this.setSpiritDidcValue();
         this.spiritSkillAddInit();
      }
      
      public function get canReward() : Boolean
      {
         var _loc3_:SpiritData = null;
         var _loc1_:Array = this.getForestSpiritList();
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc2_] as SpiritData;
            if(_loc3_.canReward)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function get isSpiritCaveFull() : Boolean
      {
         var _loc1_:Array = this.getCaveSpiritList();
         return _loc1_.length >= this.cave_slots;
      }
      
      public function get isSpiritForestFull() : Boolean
      {
         var _loc1_:Array = this.getForestSpiritList();
         return _loc1_.length >= this.forest_slots;
      }
      
      [Bindable(event="propertyChange")]
      public function get delPet() : SpiritData
      {
         return this._1335479020delPet;
      }
      
      public function set delPet(param1:SpiritData) : void
      {
         var _loc2_:Object = this._1335479020delPet;
         if(_loc2_ !== param1)
         {
            this._1335479020delPet = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"delPet",_loc2_,param1));
            }
         }
      }
   }
}

