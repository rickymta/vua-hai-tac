package copy.proxy
{
   import game.data.MainData;
   import game.data.copy.CopyInfo;
   import game.xmlParsers.copy.Copy;
   import game.xmlParsers.copy.CopyManager;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class CopyChooserProxy extends Proxy
   {
      
      public static const NAME:String = "CopyChooserProxy";
      
      private var _chooseCopyIds:Array;
      
      private var _chooseId:int;
      
      private var _currentCopyID:int;
      
      private var _id:int;
      
      public var autoEnter:Boolean;
      
      public var emptyChooser:Boolean;
      
      public var currentTaskId:int;
      
      public function CopyChooserProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function get chooseCopyIds() : Array
      {
         return this._chooseCopyIds;
      }
      
      public function set chooseCopyIds(param1:Array) : void
      {
         this._chooseCopyIds = param1;
      }
      
      public function get chooseId() : int
      {
         return this._chooseId;
      }
      
      public function set chooseId(param1:int) : void
      {
         this._chooseId = param1;
      }
      
      public function getLatestCopyChooerID() : int
      {
         return MainData.getInstance().copyData.getLatestCopyChooserID();
      }
      
      override public function getData() : Object
      {
         return data;
      }
      
      public function get choosercurrentCopyID() : int
      {
         return this._currentCopyID;
      }
      
      public function set choosercurrentCopyID(param1:int) : void
      {
         if(this._currentCopyID == param1)
         {
            return;
         }
         this._currentCopyID = param1;
         this._id = CopyManager.getCopy(this._currentCopyID).chooserID;
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function hasNext() : Boolean
      {
         return this._id < this.getLatestCopyChooerID();
      }
      
      public function hasPrev() : Boolean
      {
         return this._id > 1;
      }
      
      public function getNext() : int
      {
         if(this.hasNext())
         {
            return ++this._id;
         }
         return this._id;
      }
      
      public function getPrev() : int
      {
         if(this.hasPrev())
         {
            return --this._id;
         }
         return 1;
      }
      
      public function getCurrentCopy() : Copy
      {
         return CopyManager.getCopy(this._currentCopyID);
      }
      
      public function getCurrentCopyInfo() : CopyInfo
      {
         var _loc1_:* = data[this._currentCopyID];
         return new CopyInfo({"copyInfo":_loc1_});
      }
      
      public function getCurrentCopyChooserProgress() : Array
      {
         var _loc3_:int = 0;
         if(this.emptyChooser || !this._chooseCopyIds)
         {
            return [];
         }
         if(!MainData.getInstance().copyData.available)
         {
            return [];
         }
         var _loc1_:Array = MainData.getInstance().copyData.getCanEnterCopyIDs();
         var _loc2_:Array = [];
         for each(_loc3_ in this._chooseCopyIds)
         {
            if(_loc1_.indexOf(_loc3_) != -1)
            {
               _loc2_.push(_loc3_.toString());
            }
         }
         return _loc2_;
      }
   }
}

