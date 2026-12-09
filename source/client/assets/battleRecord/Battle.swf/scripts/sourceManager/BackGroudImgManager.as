package sourceManager
{
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import game.xmlParsers.battle.BattleConfigerXMLManager;
   import mmo.utils.DataLoader;
   
   public class BackGroudImgManager
   {
      
      private var _imgDiction:Dictionary;
      
      private var _totalImgNumber:uint;
      
      private var _loadList:Array;
      
      private var _imgBitmapData:Vector.<BitmapData>;
      
      public var backGround:BitmapData;
      
      public var backGroundEffect:MovieClip;
      
      private var imgLoadCompleteFunction:Function;
      
      private var dataLoader:DataLoader;
      
      public function BackGroudImgManager()
      {
         super();
         this._imgDiction = new Dictionary();
      }
      
      public function loadAllImg(param1:Function) : void
      {
         this.imgLoadCompleteFunction = param1;
         this.startLoad();
      }
      
      public function indexBitmapData(param1:uint) : BitmapData
      {
         if(param1 < this.totalimgNumber)
         {
            return this._imgBitmapData[param1];
         }
         return null;
      }
      
      private function startLoad() : void
      {
         this._loadList = BattleConfigerXMLManager.getAllBackGroundPath();
         this.dataLoader = new DataLoader();
         this.dataLoader.load(this._loadList,this.onLoadComplete,null,null,0,this.OnLoadError);
      }
      
      private function removeDataLoader() : void
      {
         if(this.dataLoader)
         {
            this.dataLoader.disposeAllData();
            this.dataLoader = null;
         }
      }
      
      private function onLoadComplete() : void
      {
         var _loc3_:BitmapData = null;
         this._imgBitmapData = new Vector.<BitmapData>();
         var _loc1_:uint = this._loadList.length;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this.dataLoader.getImgData(this._loadList[_loc2_]);
            if(_loc3_)
            {
               this._imgBitmapData.push(_loc3_);
            }
            _loc2_++;
         }
         if(this.imgLoadCompleteFunction != null)
         {
            this.imgLoadCompleteFunction();
            this.imgLoadCompleteFunction = null;
         }
         this._totalImgNumber = this._imgBitmapData.length;
      }
      
      private function OnLoadError() : void
      {
         this.onLoadComplete();
      }
      
      public function get totalimgNumber() : uint
      {
         return this._totalImgNumber;
      }
   }
}

