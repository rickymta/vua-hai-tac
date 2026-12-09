package game.items.framework.items
{
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.templates.Template_TimeLimit;
   import util.time.TimeManager;
   
   public class Item
   {
      
      private var _item_id:int;
      
      private var _item_num:int;
      
      private var _item_template_id:String;
      
      private var _item_time:Number;
      
      private var _item_disTime:Number;
      
      private var _quality:int;
      
      private var _va_item_text:Object;
      
      private var _template:IBasicInterface;
      
      private var _data:*;
      
      public function Item(param1:*)
      {
         super();
         this.data = param1;
      }
      
      public function get item_id() : int
      {
         return this._item_id;
      }
      
      public function get item_num() : int
      {
         return this._item_num;
      }
      
      public function updateItemNum(param1:int) : void
      {
         this._item_num = param1;
         this.data.item_num = param1;
      }
      
      public function get item_time() : Number
      {
         return this._item_time;
      }
      
      public function get data() : *
      {
         return this._data;
      }
      
      public function set data(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:Date = null;
         this._data = param1;
         for(_loc2_ in param1)
         {
            this["_" + _loc2_] = param1[_loc2_];
         }
         _loc3_ = TimeManager.setTimezoneOffset(this._item_time * 1000);
         this._item_time = _loc3_.time / 1000;
         this._template = ItemManager.getInstance().getItemTemplate(this._item_template_id);
         for(_loc2_ in this._va_item_text)
         {
            this[_loc2_] = this._va_item_text[_loc2_];
         }
      }
      
      public function clone() : game.items.framework.items.Item
      {
         return new game.items.framework.items.Item(this.data);
      }
      
      public function get item_disTime() : Number
      {
         return this._item_disTime;
      }
      
      public function set item_disTime(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         this._item_disTime = (this.item_time + param1) * 1000;
         if(this._template is Template_TimeLimit)
         {
            _loc2_ = TimeLimitItem(this).deadlineTime;
            this._item_disTime = this._item_disTime - _loc2_ > 0 ? _loc2_ : this._item_disTime;
         }
      }
      
      public function get template() : IBasicInterface
      {
         return this._template;
      }
      
      public function get itemTemplateID() : int
      {
         return this._template.id;
      }
      
      public function get info() : String
      {
         return this._template.info;
      }
      
      public function get itemBig() : String
      {
         return this._template.itemBig;
      }
      
      public function get itemClass() : int
      {
         return this._template.itemClass;
      }
      
      public function get itemSmall() : String
      {
         return this._template.itemSmall;
      }
      
      public function get smallSmallitem() : String
      {
         return this._template.smallSmallitem;
      }
      
      public function get maxStacking() : int
      {
         return this._template.maxStacking;
      }
      
      public function get name() : String
      {
         return this._template.name;
      }
      
      public function get quality() : int
      {
         return this._template.quality;
      }
      
      public function get sellable() : Boolean
      {
         return Boolean(this._template.sellable);
      }
      
      public function get sellNum() : int
      {
         return this._template.sellNum;
      }
      
      public function get sellType() : int
      {
         return this._template.sellType;
      }
      
      public function get itemProperty() : Object
      {
         return {};
      }
   }
}

