package game.manager.com
{
   import flash.system.ApplicationDomain;
   import flash.system.System;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import game.manager.UrlManager;
   import mmo.Core;
   import mmo.utils.fzip.FZip;
   import mmo.utils.fzip.FZipFile;

   /**
    * Ruffle compatibility patch of the original XmlReader.
    *
    * Original behaviour: initData() unzips xmls.txt and builds an XML object for all
    * 431 files (72 MB) in a single frame. Flash Player did that in native code; under
    * Ruffle it blocks the browser for minutes ("Page unresponsive").
    *
    * Patched behaviour: initData() only indexes the zip entries; each file is inflated
    * and turned into XML the first time getXml() asks for it, then cached exactly like
    * before. Public API and results are unchanged.
    *
    * UIloader (also patched) uses XmlReader.instance and getXml() to parse the files
    * XmlManager.initXML() needs a few per frame, so the browser stays responsive;
    * initData() therefore only indexes once, however often it is called.
    */
   public class XmlReader
   {

      private var zip:FZip;

      private var ulrArr:Array;

      private var _isPackage:Boolean = false;

      private var xmlPool:Dictionary;

      private var pending:Dictionary;

      private var _urlPackage:String;

      private var indexed:Boolean = false;

      public static var instance:XmlReader;

      public function XmlReader()
      {
         super();
         this.zip = new FZip();
         this.xmlPool = new Dictionary();
         this.pending = new Dictionary();
         instance = this;
      }

      public function get isPackage() : Boolean
      {
         return this._isPackage;
      }

      public function getXmlFileList(param1:Array, param2:String, param3:Boolean) : Array
      {
         var _loc4_:int = 0;
         this.ulrArr = [];
         this._isPackage = param3;
         this._urlPackage = param2;
         if(this._isPackage)
         {
            this.ulrArr.push(param2);
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < param1.length)
            {
               this.ulrArr.push(UrlManager.getXmlUrl(param1[_loc4_]));
               _loc4_++;
            }
         }
         return this.ulrArr;
      }

      public function getXml(param1:String) : XML
      {
         var _loc2_:String = null;
         var _loc3_:FZipFile = null;
         var _loc4_:XML = null;
         if(this._isPackage)
         {
            _loc2_ = param1.toLowerCase();
            _loc4_ = this.xmlPool[_loc2_];
            if(_loc4_ == null)
            {
               _loc3_ = this.pending[_loc2_];
               if(_loc3_ != null)
               {
                  delete this.pending[_loc2_];
                  _loc4_ = new XML(_loc3_.content);
                  _loc3_.setContent(null,false);
                  this.xmlPool[_loc2_] = _loc4_;
               }
            }
            return _loc4_;
         }
         return Core.dataLib.getXML(UrlManager.getXmlUrl(param1));
      }

      public function clearXml(param1:String) : void
      {
         var _loc2_:XML = null;
         var _loc3_:String = null;
         if(this._isPackage)
         {
            _loc3_ = param1.toLowerCase();
            _loc2_ = this.xmlPool[_loc3_];
            if(_loc2_)
            {
               System.disposeXML(_loc2_);
            }
            delete this.xmlPool[_loc3_];
            delete this.pending[_loc3_];
         }
         else
         {
            Core.dataLib.disposeData(UrlManager.getXmlUrl(param1));
         }
      }

      public function initData() : void
      {
         var _loc4_:FZipFile = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         if(!this._isPackage || this.indexed)
         {
            return;
         }
         this.indexed = true;
         var _loc1_:ByteArray = Core.dataLib.getByteArray(this._urlPackage);
         this.zip.loadBytes(_loc1_);
         while(this.zip.getFileCount())
         {
            _loc4_ = this.zip.removeFileAt(0);
            if(_loc4_.filename.lastIndexOf(".xml") != -1)
            {
               _loc5_ = _loc4_.filename.lastIndexOf(".");
               _loc6_ = _loc4_.filename.substring(0,_loc5_);
               this.pending[_loc6_.toLowerCase()] = _loc4_;
            }
         }
         Core.dataLib.disposeData(this._urlPackage);
         this.zip.close();
         this.zip = null;
      }
   }
}
