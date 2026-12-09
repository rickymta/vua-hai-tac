package mmo.utils
{
   import flash.display.Bitmap;
   import mmo.Core;
   import mmo.ui.control.IDispose;
   
   public class AutoLoadBmp extends Bitmap implements IDispose
   {
      
      private var _url:String;
      
      private var isGc:Boolean;
      
      public function AutoLoadBmp(param1:String = null, param2:Function = null)
      {
         super();
         if(param1)
         {
            this.setUrl(param1,param2);
         }
      }
      
      public function setUrl(param1:String, param2:Function = null) : void
      {
         var complete:Function = null;
         var value:String = param1;
         var comFn:Function = param2;
         complete = function():void
         {
            if(value != _url || isGc)
            {
               return;
            }
            bitmapData = Core.dataLib.getImgData(value);
            comFn && comFn();
            comFn = null;
         };
         this._url = value;
         if(this.bitmapData)
         {
            this.bitmapData = null;
         }
         if(Core.dataLib.chkData(value))
         {
            complete();
         }
         else
         {
            Core.dataLib.load([value],complete);
         }
      }
      
      public function dispose() : void
      {
         this.isGc = true;
         this.bitmapData = null;
      }
   }
}

