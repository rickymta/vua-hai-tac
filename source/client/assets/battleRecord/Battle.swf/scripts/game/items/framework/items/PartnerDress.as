package game.items.framework.items
{
   import game.data.group.HeroDataUtil;
   import game.items.framework.templates.Template_PartnerDress;
   
   public class PartnerDress extends game.items.framework.items.Item
   {
      
      private var _reinforce_level:int;
      
      private var _fight_num:int;
      
      protected var addValueDic:Object;
      
      protected var addValueUpDic:Object;
      
      protected var addValueUpDicPartnerDress:Object;
      
      public var lvLimit:int = 1;
      
      public var type:int = 1;
      
      public function PartnerDress(param1:*)
      {
         super(param1);
         this.getAddPropertyDic();
      }
      
      public static function getPartnerDressShowInfo(param1:int) : String
      {
         var _loc2_:String = "";
         return HeroDataUtil.indexHeroNameByString(String(param1));
      }
      
      protected function getAddPropertyDic() : void
      {
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         this.addValueDic = new Object();
         this.addValueUpDic = new Object();
         var _loc1_:Array = Template_PartnerDress(template).improveProperty.split(",");
         var _loc2_:Array = Template_PartnerDress(template).grownUp.split(",");
         var _loc3_:int = int(_loc1_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc1_[_loc4_].split("|");
            _loc6_ = _loc2_[_loc4_].split("|");
            this.addValueDic[uint(_loc5_[0])] = int(_loc5_[1]);
            this.addValueUpDic[uint(_loc6_[0])] = int(_loc6_[1]);
            _loc4_++;
         }
      }
      
      protected function getAddValuePartnerDress() : void
      {
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Array = null;
         var _loc11_:int = 0;
         var _loc1_:Template_PartnerDress = Template_PartnerDress(template);
         var _loc2_:Array = _loc1_.mist_level_open;
         var _loc3_:Array = _loc1_.mist_level_open_num;
         var _loc4_:int = Template_PartnerDress(template).mist_level;
         this.addValueUpDicPartnerDress = new Object();
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            if(int(_loc2_[_loc5_]) == 1)
            {
               _loc6_ = int(_loc3_[_loc5_]);
               if(this._reinforce_level >= _loc6_)
               {
                  _loc7_ = _loc1_["mist_value" + (_loc5_ + 1)].split(",");
                  _loc8_ = int(_loc1_["mist_property" + (_loc5_ + 1)]);
                  if(_loc8_ == 1)
                  {
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc10_ = String(_loc7_[_loc9_]).split("|");
                        if(this.addValueUpDicPartnerDress[int(_loc10_[0])])
                        {
                           this.addValueUpDicPartnerDress[int(_loc10_[0])] = this.addValueUpDicPartnerDress[int(_loc10_[0])] + int(_loc10_[1]);
                        }
                        else
                        {
                           this.addValueUpDicPartnerDress[int(_loc10_[0])] = int(_loc10_[1]);
                        }
                        _loc9_++;
                     }
                  }
               }
            }
            else if(int(_loc2_[_loc5_]) == 2)
            {
               _loc11_ = int(_loc3_[_loc5_]);
               if(this._fight_num >= _loc11_)
               {
                  _loc7_ = _loc1_["mist_value" + (_loc5_ + 1)].split(",");
                  _loc8_ = int(_loc1_["mist_property" + (_loc5_ + 1)]);
                  if(_loc8_ == 1)
                  {
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc10_ = String(_loc7_[_loc9_]).split("|");
                        if(this.addValueUpDicPartnerDress[int(_loc10_[0])])
                        {
                           this.addValueUpDicPartnerDress[int(_loc10_[0])] = this.addValueUpDicPartnerDress[int(_loc10_[0])] + int(_loc10_[1]);
                        }
                        else
                        {
                           this.addValueUpDicPartnerDress[int(_loc10_[0])] = int(_loc10_[1]);
                        }
                        _loc9_++;
                     }
                  }
               }
            }
            _loc5_++;
         }
      }
      
      public function getAddValueByPropertyID(param1:int) : Number
      {
         var _loc2_:int = 0;
         if(this.addValueDic == null)
         {
            this.getAddPropertyDic();
         }
         if(this.addValueDic[param1] != null)
         {
            _loc2_ = this.addValueDic[param1] + this.addValueUpDic[param1] * this.reinforce_level + _loc2_;
         }
         if(this.addValueUpDicPartnerDress[param1] != null)
         {
            _loc2_ += int(this.addValueUpDicPartnerDress[param1]);
         }
         return _loc2_;
      }
      
      public function get reinforce_level() : int
      {
         return this._reinforce_level;
      }
      
      public function set reinforce_level(param1:int) : void
      {
         this._reinforce_level = param1;
         this.getAddValuePartnerDress();
      }
      
      public function get fight_num() : int
      {
         return this._fight_num;
      }
      
      public function set fight_num(param1:int) : void
      {
         this._fight_num = param1;
      }
      
      public function get canSplit() : Boolean
      {
         return Template_PartnerDress(template).canSplit;
      }
      
      override public function clone() : game.items.framework.items.Item
      {
         return new PartnerDress(data);
      }
   }
}

