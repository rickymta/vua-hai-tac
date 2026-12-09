package mvc.view.mc
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class ActivityIcon extends UISprite
   {
      
      private var _content:DisplayObject;
      
      private var _url:String;
      
      private var _mask:Bitmap;
      
      private var _w:int;
      
      private var _h:int;
      
      public var id:int;
      
      private var bg:UISkin;
      
      private var eff:MovieClip;
      
      private var selectSK:UISkin;
      
      private var overSK:UISkin;
      
      public function ActivityIcon()
      {
         var _loc1_:Bitmap = null;
         super();
         this.bg = UIManager.getUISkin("formation_bg");
         this.bg.width = 50;
         this.bg.height = 50;
         this.addChild(this.bg);
         if($hasDefaultSkin)
         {
            _loc1_ = new Bitmap(new BitmapData($defaultWidth,$defaultHeight));
            addChild(_loc1_);
            this.mask = _loc1_;
         }
      }
      
      public function setData(param1:*) : void
      {
         var data:* = param1;
         this.clear();
         if(data is String)
         {
            this._url = data;
            if(Core.dataLib.chkData(data.toString()))
            {
               this.setData(Core.dataLib.getImg(data.toString()));
            }
            else
            {
               Core.dataLib.load([data.toString()],function():void
               {
                  setData(Core.dataLib.getImg(data.toString()));
               });
            }
         }
         else if(data is BitmapData)
         {
            data.width = this._w;
            data.height = this._h;
            this.setData(new Bitmap(data));
         }
         else if(data is DisplayObject)
         {
            data.width = this._w;
            data.height = this._h;
            this._content = addChild(data);
         }
      }
      
      override public function setSize(param1:int, param2:int) : void
      {
         this._w = param1;
         this._h = param2;
         this._content && (this._content.width = param1);
         this._content && (this._content.height = param2);
         this.bg.width = param1;
         this.bg.height = param2;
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
         super.dispose();
      }
   }
}

