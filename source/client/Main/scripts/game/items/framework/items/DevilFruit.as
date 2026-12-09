package game.items.framework.items
{
   import flash.utils.Dictionary;
   import game.items.framework.templates.Template_DevilFruit;
   import game.manager.XmlManager;
   
   public class DevilFruit extends game.items.framework.items.Item
   {
      
      protected var _exp:int;
      
      private var _levelExp:int;
      
      public var level:int;
      
      private var _refineLevel:int;
      
      private var baseValueDic:Dictionary;
      
      private var lvValueDic:Dictionary;
      
      private var baseFineValueDic:Dictionary;
      
      private var lvFineVlaueDic:Dictionary;
      
      private var baseFineMistValueDic:Dictionary;
      
      public function DevilFruit(param1:*)
      {
         var _loc4_:int = 0;
         super(param1);
         this.baseValueDic = new Dictionary();
         this.lvValueDic = new Dictionary();
         this.baseFineValueDic = new Dictionary();
         this.lvFineVlaueDic = new Dictionary();
         var _loc2_:Template_DevilFruit = template as Template_DevilFruit;
         var _loc3_:int = 0;
         _loc4_ = 1;
         while(_loc4_ <= _loc2_.numProperties)
         {
            _loc3_ = int(_loc2_["property" + _loc4_]);
            if(!this.baseValueDic[_loc3_])
            {
               this.baseValueDic[_loc3_] = 0;
            }
            if(!this.lvValueDic[_loc3_])
            {
               this.lvValueDic[_loc3_] = 0;
            }
            this.baseValueDic[_loc3_] += int(_loc2_["value" + _loc4_]);
            this.lvValueDic[_loc3_] += _loc2_.getLv_addValue(_loc4_);
            _loc4_++;
         }
         var _loc5_:int = 0;
         _loc4_ = 1;
         while(_loc4_ <= _loc2_.fine_property_num)
         {
            _loc5_ = int(_loc2_["fine_property" + _loc4_]);
            if(!this.baseFineValueDic[_loc5_])
            {
               this.baseFineValueDic[_loc5_] = 0;
            }
            if(!this.lvFineVlaueDic[_loc5_])
            {
               this.lvFineVlaueDic[_loc5_] = 0;
            }
            this.baseFineValueDic[_loc5_] += int(_loc2_["fine_value" + _loc4_]);
            this.lvFineVlaueDic[_loc5_] += _loc2_.getFineLv_addValue(_loc4_);
            _loc4_++;
         }
      }
      
      public function updateForce() : void
      {
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         this.baseFineMistValueDic = new Dictionary();
         var _loc1_:Template_DevilFruit = template as Template_DevilFruit;
         var _loc2_:int = int(_loc1_.mist_level_limit.length);
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            if(this.evo_level >= _loc1_.mist_level_limit[_loc4_])
            {
               if(int(_loc1_["mist_property" + (_loc4_ + 1)]) == 1)
               {
                  _loc5_ = String(_loc1_["mist_value" + (_loc4_ + 1)]).split(",");
                  _loc6_ = 0;
                  while(_loc6_ < _loc5_.length)
                  {
                     _loc7_ = String(_loc5_[_loc6_]).split("|");
                     _loc3_ = int(_loc7_[0]);
                     if(!this.baseFineMistValueDic[_loc3_])
                     {
                        this.baseFineMistValueDic[_loc3_] = 0;
                     }
                     this.baseFineMistValueDic[_loc3_] += int(_loc7_[1]);
                     _loc6_++;
                  }
               }
            }
            _loc4_++;
         }
      }
      
      public function getPropertyValueByPropertyID(param1:int) : int
      {
         var _loc2_:Number = 0;
         _loc2_ += this.baseValueDic[param1] ? this.baseValueDic[param1] : 0;
         _loc2_ += this.lvValueDic[param1] ? this.level * this.lvValueDic[param1] : 0;
         _loc2_ += this.baseFineValueDic[param1] ? this.baseFineValueDic[param1] : 0;
         _loc2_ += this.lvFineVlaueDic[param1] ? this.evo_level * this.lvFineVlaueDic[param1] : 0;
         if(this.baseFineMistValueDic != null)
         {
            _loc2_ += this.baseFineMistValueDic[param1] ? this.baseFineMistValueDic[param1] : 0;
         }
         return _loc2_;
      }
      
      public function getSkills() : Array
      {
         return Template_DevilFruit(template).fixedSkills;
      }
      
      public function getRemoveNeedBelly() : int
      {
         return Template_DevilFruit(template).use_costBely;
      }
      
      public function getRemoveNeedGold() : int
      {
         return Template_DevilFruit(template).use_costGold;
      }
      
      public function getRemoveNeedItem() : int
      {
         return Template_DevilFruit(template).use_needItem;
      }
      
      public function getRemoveNeedItemNum() : int
      {
         return Template_DevilFruit(template).use_needNum;
      }
      
      public function get up_id() : int
      {
         return Template_DevilFruit(template).up_id;
      }
      
      public function canUp() : Boolean
      {
         return Template_DevilFruit(template).canUp == 1;
      }
      
      public function canMerged() : Boolean
      {
         return Template_DevilFruit(template).exp_eat != 0;
      }
      
      public function canDeleted() : int
      {
         return Template_DevilFruit(template).canDeleted;
      }
      
      public function mergeAddExp() : int
      {
         return Template_DevilFruit(template).exp_eat;
      }
      
      public function get evo_level() : int
      {
         return this._refineLevel;
      }
      
      public function set evo_level(param1:int) : void
      {
         this._refineLevel = param1;
         this.updateForce();
      }
      
      public function get exp() : int
      {
         return this._exp;
      }
      
      public function set exp(param1:int) : void
      {
         this._exp = param1;
         this.refreshFruitLevel();
      }
      
      public function getSkill() : int
      {
         var _loc1_:Array = Template_DevilFruit(template).up_skills.split(",");
         return _loc1_[this.level];
      }
      
      public function canEquipBySlot(param1:int) : Boolean
      {
         var _loc3_:Array = null;
         var _loc2_:String = Template_DevilFruit(template).can_equipSlot;
         if(_loc2_ == "")
         {
            return false;
         }
         if(_loc2_.indexOf(",") == -1)
         {
            return int(_loc2_) == param1;
         }
         _loc3_ = _loc2_.split(",");
         return _loc3_.indexOf(String(param1)) != -1;
      }
      
      public function refreshFruitLevel() : void
      {
         var up_id:int = 0;
         var upXML:XML = null;
         var fruitExp:int = 0;
         var newLevel:int = 0;
         if(Template_DevilFruit(template).canUp)
         {
            up_id = Template_DevilFruit(template).up_id;
            upXML = XmlManager.getXml("experiencelevelup").children().(@id == up_id)[0];
            fruitExp = this.exp;
            newLevel = 1;
            while(fruitExp >= 0)
            {
               if(newLevel - 1 >= Template_DevilFruit(template).max_lv)
               {
                  break;
               }
               this._levelExp = fruitExp;
               fruitExp -= int(upXML.attribute("exp_lv" + newLevel));
               if(fruitExp < 0)
               {
                  break;
               }
               newLevel++;
            }
            newLevel--;
            this.level = newLevel;
         }
      }
      
      public function get levelExp() : int
      {
         return this._levelExp;
      }
      
      public function get samePropertyId() : Array
      {
         var _loc1_:Template_DevilFruit = template as Template_DevilFruit;
         if(_loc1_.samePropertyId == "")
         {
            return [];
         }
         return _loc1_.samePropertyId.split("|");
      }
      
      public function get sameEffectId() : Array
      {
         var _loc1_:Template_DevilFruit = template as Template_DevilFruit;
         if(_loc1_.sameEffectId == "")
         {
            return [];
         }
         return _loc1_.sameEffectId.split("|");
      }
      
      public function hasSamePropertyOrEffect(param1:DevilFruit) : Boolean
      {
         var _loc2_:Boolean = this.filterArrs(this.samePropertyId,param1.samePropertyId);
         var _loc3_:Boolean = this.filterArrs(this.sameEffectId,param1.sameEffectId);
         return _loc3_ || _loc2_;
      }
      
      private function filterArrs(param1:Array, param2:Array) : Boolean
      {
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(param2.indexOf(param1[_loc4_]) != -1)
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      override public function clone() : game.items.framework.items.Item
      {
         return new DevilFruit(data);
      }
   }
}

