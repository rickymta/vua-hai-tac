package game.items
{
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import game.clientTrace;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.templates.AbstractItemTemplate;
   import game.items.framework.templates.Template_BaseItem;
   
   public class ItemManager
   {
      
      private static var _instance:ItemManager;
      
      private static var _packagePath:String;
      
      private var _systemItemDic:Dictionary;
      
      private var _usersItemDic:Dictionary;
      
      private var _itemProtoDic:Dictionary;
      
      private var _items:XML;

      // Ruffle patch: id -> first <item> node, built once from _items (see getItemTemplate).
      private var _itemIndex:Object;

      private var _itemIndexOf:XML;
      
      public function ItemManager(param1:Singleton)
      {
         super();
         if(!param1)
         {
            throw new Error("Singleton Error");
         }
         this.init();
      }
      
      public static function getInstance() : ItemManager
      {
         return _instance = _instance || new ItemManager(new Singleton());
      }
      
      private static function creatProtoItem(param1:XML) : AbstractItemTemplate
      {
         var _loc2_:AbstractItemTemplate = new (getDefinitionByName(_packagePath + "." + ItemTemplate.getTemplate(param1.@itemClass).name) as Class)() as AbstractItemTemplate;
         _loc2_.xml = param1;
         return _loc2_;
      }
      
      public function setItemOwner(param1:Object, param2:Boolean) : void
      {
         var _loc3_:int = 0;
         if(param1 is game.items.framework.items.Item)
         {
            _loc3_ = game.items.framework.items.Item(param1).item_id;
         }
         else
         {
            if(!(param1 is int))
            {
               throw new Error("参数item只能是整数或者Item对象.");
            }
            _loc3_ = int(param1);
         }
         if(param2)
         {
         }
      }
      
      public function regItemInstance(param1:game.items.framework.items.Item, param2:Boolean = true) : void
      {
         if(param2)
         {
            if(this._systemItemDic[param1.item_id])
            {
               delete this._systemItemDic[param1.item_id];
               clientTrace("系统物品改为用户物品");
            }
            this._usersItemDic[param1.item_id] = param1;
         }
         else
         {
            if(this._usersItemDic[param1.item_id])
            {
               delete this._usersItemDic[param1.item_id];
               clientTrace("用户物品改为系统物品");
            }
            this._systemItemDic[param1.item_id] = param1;
         }
      }
      
      public function unregItemInstance(param1:int, param2:Boolean = true) : void
      {
         if(param2)
         {
            delete this._usersItemDic[param1];
         }
         else
         {
            delete this._systemItemDic[param1];
         }
      }
      
      public function hasItem(param1:int) : Boolean
      {
         return Boolean(this._usersItemDic[param1]);
      }
      
      public function numItems(param1:int) : int
      {
         var _loc3_:game.items.framework.items.Item = null;
         var _loc2_:int = 0;
         for each(_loc3_ in this._usersItemDic)
         {
            if(IBasicInterface(_loc3_.template).id == param1)
            {
               _loc2_ += _loc3_.item_num;
            }
         }
         return _loc2_;
      }
      
      public function getItemInstanceByID(param1:int) : game.items.framework.items.Item
      {
         if(this._usersItemDic[param1])
         {
            return this._usersItemDic[param1];
         }
         return this._systemItemDic[param1];
      }
      
      public function itemExist(param1:int) : Boolean
      {
         return Boolean(this._usersItemDic[param1] || this._systemItemDic[param1]);
      }
      
      private function init() : void
      {
         _packagePath = getQualifiedClassName(Template_BaseItem);
         if(_packagePath.indexOf("::") != -1)
         {
            _packagePath = _packagePath.slice(0,_packagePath.indexOf("::"));
         }
         this._itemProtoDic = new Dictionary();
         this._usersItemDic = new Dictionary();
         this._systemItemDic = new Dictionary();
      }
      
      public function initItemData(param1:XML) : void
      {
         ItemTemplate.initialization(param1.templates[0]);
         ItemFunction.initialization(param1.functions[0]);
         ItemProperty.initialization(param1.properties[0]);
         this._items = param1.items[0];
      }
      
      private function creatItemProto(param1:XML) : void
      {
         var _loc2_:XML = null;
         for each(_loc2_ in param1.children())
         {
            this._itemProtoDic[_loc2_.id.toString()] = creatProtoItem(_loc2_);
         }
      }
      
      public function getItemTemplate(param1:String) : IBasicInterface
      {
         var node:XML = null;
         var key:String = null;
         var itemID:String = param1;
         if(!this._itemProtoDic[itemID])
         {
            // Ruffle patch: the original ran the E4X filter _items.children().(@id == itemID)
            // for every template not cached yet. Each run scans all ~4,600 items of
            // itemconfig.xml, which takes seconds under Ruffle (about 1.7 s per hero at login).
            // Same lookup (first node whose id matches), from an index built once.
            if(this._itemIndex == null || this._itemIndexOf != this._items)
            {
               this._itemIndex = {};
               this._itemIndexOf = this._items;
               for each(node in this._items.children())
               {
                  if(node.@id.length() > 0)
                  {
                     key = String(node.@id);
                     if(!this._itemIndex.hasOwnProperty(key))
                     {
                        this._itemIndex[key] = node;
                     }
                  }
               }
            }
            node = this._itemIndex.hasOwnProperty(itemID) ? this._itemIndex[itemID] : null;
            if(node == null)
            {
               throw new Error("物品" + itemID + "不存在或者未注册");
            }
            this._itemProtoDic[itemID] = creatProtoItem(node);
         }
         return this._itemProtoDic[itemID];
      }
   }
}

class Singleton
{
   
   public function Singleton()
   {
      super();
   }
}
