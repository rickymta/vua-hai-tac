package mmo.utils
{
   import flash.display.Bitmap;
   import game.manager.AssetManager;
   import mmo.Core;
   import mmo.ui.control.IDispose;
   
   public class AutoLoadBmpForSwf extends Bitmap implements IDispose
   {
      
      private var _url:String;
      
      private var _className:String;
      
      private var isGc:Boolean;
      
      private var _comFn:Function;
      
      public function AutoLoadBmpForSwf()
      {
         super();
      }
      
      public function setUrl(param1:String, param2:String, param3:Function = null, param4:Boolean = true) : void
      {
         var complete:Function = null;
         var value:String = param1;
         var className:String = param2;
         var comFn:Function = param3;
         var i:Boolean = param4;
         complete = function():void
         {
            if(value != _url || isGc)
            {
               return;
            }
            bitmapData = AssetManager.getImgData(className);
            comFn && comFn();
         };
         if(this._url == value && this._className == className && this._comFn == comFn)
         {
            return;
         }
         this.clear();
         this._url = value;
         this._className = className;
         this._comFn = comFn;
         if(Core.dataLib.chkData(value))
         {
            complete();
         }
         else
         {
            Core.dataLib.load([value],complete);
         }
      }
      
      private function clear() : void
      {
         if(this.bitmapData)
         {
            this.bitmapData.dispose();
         }
         this.bitmapData = null;
      }
      
      public function dispose() : void
      {
         this.isGc = true;
         this._comFn = null;
         this.clear();
      }
   }
}

