package mmo.utils
{
   import com.worlize.gif.GIFPlayer;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.TimerEvent;
   import flash.system.System;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import mmo.utils.dataLoader.loadTypes.BaseLoader;
   import mmo.utils.dataLoader.loadTypes.BinaryLoader;
   import mmo.utils.dataLoader.loadTypes.ImageLoader;
   import mmo.utils.dataLoader.loadTypes.SwfLoader;
   import mmo.utils.dataLoader.loadTypes.TzLoader;
   import mmo.utils.dataLoader.loadTypes.XmlLoader;
   import mmo.utils.dataLoader.model.LoadDataItem;
   
   public class DataLoader
   {
      
      public static var BASEURL:String = "f:/assets/";
      
      public static const defaultMaxConnect:int = 3;
      
      private var updateTimer:int = 40;
      
      public var urlCacheKey:String = "";
      
      private var queue_LoadDataItem:Array;
      
      private var data:Dictionary;
      
      private var now_parameter:*;
      
      private var now_dicUrl:Dictionary;
      
      private var now_fnLoadError:Function;
      
      private var now_fnLoading:Function;
      
      private var now_fnLoaded:Function;
      
      private var now_fnStartLoad:Function;
      
      private var isLoading:Boolean;
      
      private var nowCount:int;
      
      private var dic_loader:Object;
      
      private var loaderArr:Array;
      
      private var timer:Timer;
      
      private var _nowBytes:int;
      
      private var allBytes:int;
      
      private var _curPer:Number;
      
      private var hasLoadError:Boolean;
      
      private var maxConnect:int;
      
      private var curConnect:int;
      
      private var curLoadCount:int;
      
      public function DataLoader()
      {
         super();
         this.queue_LoadDataItem = new Array();
         this.data = new Dictionary(true);
         this.loaderArr = new Array();
         this.timer = new Timer(this.updateTimer);
         this.timer.addEventListener(TimerEvent.TIMER,this.refreshProcess);
         this.initLoader();
      }
      
      private function initLoader() : void
      {
         this.dic_loader = {};
         this.addLoaders(ImageLoader,".jpg",".png",".i.txt");
         this.addLoaders(SwfLoader,".swf");
         this.addLoaders(XmlLoader,".xml");
         this.addLoaders(TzLoader,".tz.txt");
      }
      
      public function get nowBytes() : int
      {
         return this._nowBytes;
      }
      
      public function addLoaders(param1:Class, ... rest) : void
      {
         var _loc3_:String = null;
         for each(_loc3_ in rest)
         {
            this.dic_loader[_loc3_] = param1;
         }
      }
      
      public function get progress() : Number
      {
         return this._curPer;
      }
      
      public function get proPercent() : int
      {
         return this._curPer * 100 >> 0;
      }
      
      public function load(param1:Array, param2:Function = null, param3:Function = null, param4:Function = null, param5:int = 0, param6:Function = null, param7:int = 0, param8:int = 0, param9:* = null) : void
      {
         var _loc10_:LoadDataItem = new LoadDataItem();
         _loc10_.urlArr = param1.concat([]);
         _loc10_.fnComplete = param2;
         _loc10_.fnLoading = param3;
         _loc10_.fnStartLoad = param4;
         _loc10_.priority = param5;
         _loc10_.fnLoadError = param6;
         _loc10_.maxTry = param7;
         _loc10_.maxConnect = param8;
         _loc10_.parameter = param9;
         this.loadItem(_loc10_);
      }
      
      private function loadItem(param1:LoadDataItem) : void
      {
         this.queue_LoadDataItem.push(param1);
         if(this.isLoading)
         {
            return;
         }
         this.beginLoad();
      }
      
      private function beginLoad() : void
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:Class = null;
         var _loc8_:BaseLoader = null;
         this.queue_LoadDataItem.sortOn("priority",Array.DESCENDING | Array.NUMERIC);
         var _loc1_:LoadDataItem = this.queue_LoadDataItem.shift();
         this.now_parameter = _loc1_.parameter;
         this.now_fnLoaded = _loc1_.fnComplete;
         this.now_fnLoading = _loc1_.fnLoading;
         this.now_fnStartLoad = _loc1_.fnStartLoad;
         this.now_fnLoadError = _loc1_.fnLoadError;
         var _loc2_:Array = _loc1_.urlArr;
         this.maxConnect = _loc1_.maxConnect ? _loc1_.maxConnect : DataLoader.defaultMaxConnect;
         _loc1_.clear();
         this.isLoading = true;
         this.curLoadCount = this.nowCount = _loc2_.length;
         this.curConnect = 0;
         this.loaderArr.length = 0;
         this.now_dicUrl = new Dictionary();
         this.hasLoadError = false;
         var _loc3_:Object = {};
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc5_ = _loc2_[_loc4_];
            if(!_loc5_)
            {
               throw new Error("加载路径为空," + _loc5_);
            }
            _loc6_ = _loc5_.toLowerCase();
            if(Boolean(this.data[_loc2_[_loc4_]]) || Boolean(_loc3_[_loc6_]))
            {
               --this.nowCount;
            }
            else
            {
               _loc7_ = this.dic_loader[this.getFileExtension(_loc5_)] as Class;
               if(!_loc7_)
               {
                  _loc7_ = BinaryLoader;
               }
               _loc8_ = new _loc7_() as BaseLoader;
               _loc8_.maxTry = _loc1_.maxTry;
               _loc8_.addEventListener(Event.COMPLETE,this.endLoad);
               _loc8_.addEventListener(IOErrorEvent.IO_ERROR,this.errorLoad);
               this.loaderArr.push(_loc8_);
               _loc3_[_loc6_] = true;
               this.now_dicUrl[_loc8_] = _loc5_;
            }
            _loc4_++;
         }
         this.now_fnStartLoad && this.now_fnStartLoad.call();
         if(!this.nowCount)
         {
            this.completeLoad();
            return;
         }
         this.runLoad();
         this.now_fnLoading && this.timer.start();
      }
      
      private function runLoad() : void
      {
         while(this.loadNext())
         {
         }
      }
      
      private function loadNext() : Boolean
      {
         if(this.curConnect >= this.maxConnect || !this.loaderArr.length)
         {
            return false;
         }
         ++this.curConnect;
         var _loc1_:BaseLoader = this.loaderArr.pop() as BaseLoader;
         var _loc2_:String = this.now_dicUrl[_loc1_];
         _loc1_.load(BASEURL + _loc2_ + this.urlCacheKey);
         return true;
      }
      
      private function refreshProcess(param1:Event) : void
      {
         var _loc4_:BaseLoader = null;
         var _loc5_:Object = null;
         this._nowBytes = 0;
         this.allBytes = 0;
         this._curPer = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         for(_loc5_ in this.now_dicUrl)
         {
            _loc4_ = _loc5_ as BaseLoader;
            _loc2_ = int(_loc4_.bytesLoaded);
            _loc3_ = int(_loc4_.bytesTotal);
            if(_loc3_)
            {
               this._curPer += _loc2_ / _loc3_ / this.curLoadCount;
               this._nowBytes += _loc2_;
               this.allBytes += _loc3_;
            }
         }
         if(!this.nowCount && !this.hasLoadError)
         {
            this._curPer = 1;
         }
         this.now_fnLoading && this.now_fnLoading();
      }
      
      private function completeLoad() : void
      {
         this.timer.running && this.timer.stop();
         this.now_fnLoading && this.refreshProcess(null);
         if(this.hasLoadError)
         {
            trace("队列加载失败,调用fnLoadError");
            this.now_fnLoadError && this.now_fnLoadError();
         }
         else if(this.now_parameter)
         {
            this.now_fnLoaded && this.now_fnLoaded(this.now_parameter);
         }
         else
         {
            this.now_fnLoaded && this.now_fnLoaded();
         }
         this.isLoading = false;
         if(this.queue_LoadDataItem.length)
         {
            this.beginLoad();
         }
         else
         {
            this.now_parameter = null;
            this.now_fnLoaded = null;
            this.now_fnLoading = null;
            this.now_dicUrl = null;
            this.now_fnLoadError = null;
            this.now_fnStartLoad = null;
         }
      }
      
      private function errorLoad(param1:IOErrorEvent) : void
      {
         this.hasLoadError = true;
         var _loc2_:BaseLoader = BaseLoader(param1.currentTarget);
         var _loc3_:String = this.now_dicUrl[_loc2_];
         _loc2_.removeEventListener(Event.COMPLETE,this.endLoad);
         _loc2_.removeEventListener(IOErrorEvent.IO_ERROR,this.errorLoad);
         _loc2_.clear();
         trace("载入失败~~~~~" + _loc3_ + "  [" + param1.text + "]");
         --this.curConnect;
         --this.nowCount;
         if(this.nowCount)
         {
            this.runLoad();
         }
         else
         {
            this.completeLoad();
         }
      }
      
      private function endLoad(param1:Event) : void
      {
         var _loc4_:GIFPlayer = null;
         var _loc2_:BaseLoader = param1.currentTarget as BaseLoader;
         var _loc3_:String = this.now_dicUrl[_loc2_];
         this.data[_loc3_] = _loc2_.data;
         if(this.getFileExtension(_loc3_) == ".gif")
         {
            _loc4_ = new GIFPlayer();
            _loc4_.loadBytes(_loc2_.data as ByteArray,_loc3_);
         }
         _loc2_.removeEventListener(Event.COMPLETE,this.endLoad);
         _loc2_.removeEventListener(IOErrorEvent.IO_ERROR,this.errorLoad);
         _loc2_.clear();
         trace("载入资源~~~~~",_loc3_);
         --this.curConnect;
         --this.nowCount;
         if(this.nowCount)
         {
            this.runLoad();
         }
         else
         {
            this.completeLoad();
         }
      }
      
      private function checkFileExtension(param1:String) : Boolean
      {
         var _loc2_:String = param1.substr(param1.indexOf(".") + 1).toLowerCase();
         if(_loc2_ == "png" || _loc2_ == "jpg")
         {
            return true;
         }
         return false;
      }
      
      private function getFileExtension(param1:String) : String
      {
         return param1.substr(param1.indexOf(".")).toLowerCase();
      }
      
      public function getObject(param1:String) : Object
      {
         return this.data[param1] as Object;
      }
      
      public function getImgData(param1:String) : BitmapData
      {
         return this.data[param1] as BitmapData;
      }
      
      public function getImg(param1:String) : Bitmap
      {
         return new Bitmap(this.data[param1]);
      }
      
      public function getXML(param1:String) : XML
      {
         return this.data[param1] as XML;
      }
      
      public function getByteArray(param1:String) : ByteArray
      {
         return this.data[param1] as ByteArray;
      }
      
      public function getArray(param1:String) : Array
      {
         var _loc2_:Array = this.data[param1] as Array;
         _loc2_ = [this.data[param1]];
         _loc2_ || _loc2_;
         return _loc2_;
      }
      
      public function chkData(param1:String) : Boolean
      {
         return param1 in this.data;
      }
      
      public function disposeData(param1:String) : Boolean
      {
         var _loc2_:Boolean = Boolean(this.data[param1]);
         if(this.data[param1] is BitmapData)
         {
            BitmapData(this.data[param1]).dispose();
         }
         if(this.data[param1] is ByteArray)
         {
            ByteArray(this.data[param1]).clear();
         }
         if(this.data[param1] is XML)
         {
            System.disposeXML(this.data[param1] as XML);
         }
         delete this.data[param1];
         return _loc2_;
      }
      
      public function disposeAllData() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this.data)
         {
            this.disposeData(_loc1_);
         }
      }
   }
}

