package game.xmlParsers.user
{
   import flash.utils.Dictionary;
   
   public class TitleManager
   {
      
      private static var _titleManager:TitleManager;
      
      private var dic:Dictionary;
      
      private var _data:Array;
      
      public function TitleManager(param1:PrivateClass)
      {
         super();
         this.dic = new Dictionary();
      }
      
      public static function getInstance() : TitleManager
      {
         return _titleManager = _titleManager || new TitleManager(new PrivateClass());
      }
      
      public function initXML(param1:XML) : void
      {
         var _loc4_:TitleData = null;
         var _loc2_:int = param1.children().length();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new TitleData();
            _loc4_.setData(param1.title[_loc3_]);
            this.dic[int(param1.title[_loc3_].@titleID)] = _loc4_;
            _loc3_ += 1;
         }
      }
      
      public function getTitleNameByID(param1:int) : TitleData
      {
         return this.dic[param1];
      }
      
      public function getTitles() : Array
      {
         var _loc1_:String = null;
         if(!this._data)
         {
            this._data = [];
            for(_loc1_ in this.dic)
            {
               this._data.push(this.dic[_loc1_]);
            }
            this._data.sortOn(["unget_type","priority_level"],[Array.NUMERIC,Array.NUMERIC]);
         }
         return this._data;
      }
   }
}

class PrivateClass
{
   
   public function PrivateClass()
   {
      super();
   }
}
