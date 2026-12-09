package mmo.ui.container
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   
   public class Icon extends UISprite
   {
      
      private var _content:DisplayObject;
      
      private var _url:String;
      
      private var _mask:Bitmap;
      
      private var isClear:Boolean;
      
      public function Icon()
      {
         var _loc1_:Bitmap = null;
         super();
         if($hasDefaultSkin)
         {
            _loc1_ = new Bitmap(new BitmapData($defaultWidth,$defaultHeight));
            addChild(_loc1_);
            this.mask = _loc1_;
         }
      }
      
      public function setMask(param1:int, param2:int, param3:int = 0, param4:int = 0) : void
      {
         this._mask = new Bitmap(new BitmapData(param1,param2));
         this._mask.x = param3;
         this._mask.y = param4;
         addChild(this._mask);
         this.mask = this._mask;
      }
      
      public function setData(param1:*, param2:Function = null) : void
      {
         var data:* = param1;
         var comFn:Function = param2;
         this.clear();
         if(data is String)
         {
            this._url = data;
            if(Core.dataLib.chkData(data.toString()))
            {
               this.setData(Core.dataLib.getImg(data.toString()));
               comFn && comFn();
            }
            else
            {
               Core.dataLib.load([data.toString()],function():void
               {
                  if(isClear)
                  {
                     return;
                  }
                  try
                  {
                     if(data.toString() == _url)
                     {
                        setData(Core.dataLib.getImg(data.toString()));
                        comFn && comFn();
                     }
                  }
                  catch(e:Error)
                  {
                     trace();
                  }
               });
            }
         }
         else if(data is BitmapData)
         {
            this.setData(new Bitmap(data));
            comFn && comFn();
         }
         else if(data is DisplayObject)
         {
            this._content = addChild(data);
            comFn && comFn();
         }
      }
      
      public function clear() : void
      {
         if(this._content is MovieClip)
         {
            MovieClip(this._content).stop();
         }
         this._content && this._content.parent && removeChild(this._content);
      }
      
      override public function dispose() : void
      {
         this.clear();
         this.isClear = true;
         if(this._content is Bitmap)
         {
            Bitmap(this._content).bitmapData = null;
         }
         this._content = null;
         super.dispose();
      }
      
      public function clone() : Bitmap
      {
         return new Bitmap((this._content as Bitmap).bitmapData.clone());
      }
   }
}

