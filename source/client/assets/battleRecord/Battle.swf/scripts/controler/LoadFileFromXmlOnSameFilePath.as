package controler
{
   import mmo.utils.DataLoader;
   
   public class LoadFileFromXmlOnSameFilePath
   {
      
      private var xml:XML;
      
      private var idTag:String;
      
      private var fileNameTag:String;
      
      private var path:String;
      
      private var _loader:DataLoader;
      
      private var pathList:Array;
      
      private var completeCallBack:Function;
      
      private var errorCallback:Function;
      
      private var filetype:String;
      
      private var _xmlLoadList:Array;
      
      public function LoadFileFromXmlOnSameFilePath()
      {
         super();
      }
      
      private static function getTag(param1:XML, param2:String) : String
      {
         var _loc3_:XMLList = param1.attribute(param2);
         return _loc3_.toString();
      }
      
      public function load(param1:XML, param2:String, param3:String, param4:String = "", param5:Function = null, param6:Function = null, param7:String = "") : void
      {
         this._xmlLoadList = new Array();
         this.completeCallBack = param5;
         this.errorCallback = param6;
         this.filetype = param7;
         this.idTag = param2;
         this.fileNameTag = param3;
         this.path = param4;
         this.xml = param1;
         this.getLoadList();
         this._loader = new DataLoader();
         this._loader.load(this.pathList,this.onLoadComplete,null,null,0,this.errorCallback);
      }
      
      public function getXML(param1:String) : XML
      {
         return this._loader.getXML(this.path + param1);
      }
      
      public function getLoadedAllData() : Array
      {
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         while(_loc2_ < this.pathList.length)
         {
            _loc1_.push(this.loader.getObject(this.pathList[_loc2_]));
            _loc2_++;
         }
         return _loc1_;
      }
      
      private function getLoadList() : void
      {
         var _loc4_:String = null;
         var _loc5_:Boolean = false;
         this.pathList = [];
         var _loc1_:XMLList = this.xml.children();
         var _loc2_:uint = uint(_loc1_.length());
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = getTag(_loc1_[_loc3_],this.fileNameTag);
            if((Boolean(_loc4_)) && _loc4_ != "")
            {
               if(this.filetype == null || this.filetype == "")
               {
                  this.pathList.push(this.path + _loc4_);
               }
               else
               {
                  _loc5_ = (this.path + _loc4_).indexOf(this.filetype) >= 0;
                  if(_loc5_)
                  {
                     this.pathList.push(this.path + _loc4_);
                  }
               }
               if(Boolean(_loc4_) && _loc4_.indexOf(".xml") > 0)
               {
                  this._xmlLoadList.push(this.path + _loc4_);
               }
            }
            _loc3_++;
         }
      }
      
      private function onLoadComplete() : void
      {
         if(this.completeCallBack != null)
         {
            this.completeCallBack();
            this.completeCallBack = null;
         }
      }
      
      private function onLoadError() : void
      {
         if(this.errorCallback != null)
         {
            this.errorCallback();
            this.errorCallback = null;
         }
      }
      
      public function get loader() : DataLoader
      {
         return this._loader;
      }
      
      public function get xmlLoadList() : Array
      {
         return this._xmlLoadList;
      }
      
      public function dispose() : void
      {
         if(this._loader)
         {
            this._loader.disposeAllData();
            this._loader = null;
         }
         this.completeCallBack = null;
         this.errorCallback = null;
         this.xml = null;
      }
   }
}

