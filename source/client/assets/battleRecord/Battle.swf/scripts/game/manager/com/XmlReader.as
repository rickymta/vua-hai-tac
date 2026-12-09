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
   
   public class XmlReader
   {
      
      private var zip:FZip;
      
      private var ulrArr:Array;
      
      private var _isPackage:Boolean = false;
      
      private var xmlPool:Dictionary;
      
      private var _urlPackage:String;
      
      public function XmlReader()
      {
         super();
         this.zip = new FZip();
         this.xmlPool = new Dictionary();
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
      
      private function addXml(param1:String, param2:ByteArray) : void
      {
         this.xmlPool[param1] = new XML(param2);
      }
      
      public function getXml(param1:String) : XML
      {
         if(this._isPackage)
         {
            return this.xmlPool[param1.toLowerCase()];
         }
         return Core.dataLib.getXML(UrlManager.getXmlUrl(param1));
      }
      
      public function clearXml(param1:String) : void
      {
         var _loc2_:XML = null;
         if(this._isPackage)
         {
            _loc2_ = this.xmlPool[param1.toLowerCase()];
            if(_loc2_)
            {
               System.disposeXML(_loc2_);
            }
            delete this.xmlPool[param1.toLowerCase()];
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
         if(!this._isPackage)
         {
            return;
         }
         var _loc1_:ByteArray = Core.dataLib.getByteArray(this._urlPackage);
         var _loc2_:Class = ApplicationDomain.currentDomain.getDefinition("DLoader") as Class;
         _loc1_ = Object(new _loc2_())["decryptBytes"](_loc1_);
         this.zip.loadBytes(_loc1_);
         var _loc3_:int = 0;
         while(this.zip.getFileCount())
         {
            _loc4_ = this.zip.removeFileAt(_loc3_);
            if(_loc4_.filename.lastIndexOf(".xml") != -1)
            {
               _loc5_ = _loc4_.filename.lastIndexOf(".");
               _loc6_ = _loc4_.filename.substring(0,_loc5_);
               this.addXml(_loc6_.toLowerCase(),_loc4_.content);
               _loc4_.setContent(null,false);
            }
         }
         Core.dataLib.disposeData(this._urlPackage);
         this.zip.close();
         this.zip = null;
      }
   }
}

