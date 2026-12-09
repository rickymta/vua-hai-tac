package game.data.group
{
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   
   public class HeroGoodWillClassItem
   {
      
      public var name:String;
      
      public var path:String;
      
      private var _id:String;
      
      public var des:String;
      
      public function HeroGoodWillClassItem(param1:String = null)
      {
         super();
         this.id = param1;
      }
      
      public function get isNull() : Boolean
      {
         if(this._id != null && this._id != "" && int(this._id) > 0)
         {
            return false;
         }
         return true;
      }
      
      public function get id() : String
      {
         return this._id;
      }
      
      public function set id(param1:String) : void
      {
         var _loc2_:XML = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         this._id = param1;
         if(this.id != "" && this.id != null && int(this.id) > 0)
         {
            if(!XmlManager.goodWillTypeItem)
            {
               throw new Error("goodWillTypeItem.xml is null::bug id : 2012-7-6 14:41:50");
            }
            _loc3_ = XmlManager.goodWillTypeItem.children().length();
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               if(XmlManager.goodWillTypeItem.children()[_loc4_].@id == this._id)
               {
                  _loc2_ = XmlManager.goodWillTypeItem.children()[_loc4_];
               }
               _loc4_++;
            }
            this.des = _loc2_.@des;
            this.name = _loc2_.@name;
            this.path = UrlManager.getGoodWillClassItemImg(_loc2_.@pach);
         }
      }
   }
}

