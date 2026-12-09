package game.items.framework.items
{
   import game.items.framework.templates.Template_Element;
   import game.xmlParsers.upgrade.UpgradeManager;
   
   public class ElementItem extends game.items.framework.items.Item
   {
      
      private var _level:int = 1;
      
      private var _exp:int;
      
      private var _levelExp:int;
      
      private var _temp:Template_Element;
      
      public function ElementItem(param1:*)
      {
         super(param1);
      }
      
      public function get level() : int
      {
         this.refreshlevel();
         return this._level;
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
      }
      
      public function get exp() : int
      {
         return this._exp;
      }
      
      public function get levelExp() : int
      {
         return this._levelExp;
      }
      
      public function get type() : int
      {
         return this._temp.type;
      }
      
      public function get lvLimit() : int
      {
         return this._temp.lvLimit;
      }
      
      public function get baseExp() : int
      {
         return this._temp.exp_eat;
      }
      
      public function getNextLevelNeedExp() : int
      {
         var _loc1_:XML = UpgradeManager.instance.getUpgradeInfoByID(this._temp.up_id);
         return int(_loc1_.attribute("lv_" + (this._level + 1)));
      }
      
      public function refreshlevel() : void
      {
         if(!this._temp)
         {
            this._temp = this.template as Template_Element;
         }
         var _loc1_:XML = UpgradeManager.instance.getUpgradeInfoByID(this._temp.up_id);
         var _loc2_:int = this.exp;
         var _loc3_:int = 2;
         while(_loc2_ >= 0)
         {
            if(_loc3_ - 1 >= this._temp.max_lv)
            {
               break;
            }
            this._levelExp = _loc2_;
            _loc2_ -= int(_loc1_.attribute("lv_" + _loc3_));
            if(_loc2_ < 0)
            {
               break;
            }
            _loc3_++;
         }
         _loc3_--;
         this._level = _loc3_;
      }
      
      public function set exp(param1:int) : void
      {
         this._exp = param1;
         this.refreshlevel();
      }
      
      public function getPropertyValueById(param1:int) : Number
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = this._temp.numProperties;
         var _loc3_:Number = 0;
         var _loc4_:int = 1;
         while(_loc4_ <= _loc2_)
         {
            _loc5_ = int(this._temp["property" + _loc4_]);
            if(_loc5_ == param1)
            {
               _loc6_ = int(this._temp["value" + _loc4_]);
               _loc7_ = int(this._temp["lv_addValue_" + _loc4_]);
               _loc3_ += _loc6_ + (this._level - 1) * _loc7_;
            }
            _loc4_++;
         }
         return _loc3_;
      }
   }
}

