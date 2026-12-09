package collections.view
{
   import collections.view.preview.PreviewPopup;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   
   public class SlotUI extends Button
   {
      
      protected var _image:Bitmap;
      
      protected var imgURL:String;
      
      protected var tid:int;
      
      private var _scaleX:Number = 1;
      
      private var _scaleY:Number = 1;
      
      protected var previewClazz:Class;
      
      protected var previewPopupWidth:int = 330;
      
      protected var previewPopupHeight:int = 379;
      
      public function SlotUI(width:int = 50, height:int = 50)
      {
         super("",null,50,UIManager.getMultiUISkin("batlleHeroHead"));
         this._image = new Bitmap();
         this._scaleX = 50 / width;
         this._scaleY = 50 / height;
         this.addChild(this._image);
         this.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(event:MouseEvent) : void
      {
         var win:PreviewPopup = new PreviewPopup(this.previewPopupWidth,this.previewPopupHeight);
         PopUpCenter.addPopUp(PreviewPopup.NAME,win,true,true);
         win.setData(this.tid,this.previewClazz);
         win.setTitle(this.getItemName(this.tid));
      }
      
      public function setData(id:uint) : void
      {
      }
      
      protected function getItemName(id:int) : String
      {
         return "";
      }
      
      protected function loadImage(imgURL:String) : void
      {
         this.imgURL = imgURL;
         if(imgURL != null && imgURL != "")
         {
            if(Core.dataLib.chkData(imgURL))
            {
               this._image.bitmapData = this.scaleBitmapData(Core.dataLib.getImgData(imgURL),this._scaleX,this._scaleY);
            }
            else
            {
               Core.dataLib.load([imgURL],this.onImgLoadComplete);
            }
         }
         else
         {
            this._image.bitmapData = null;
         }
      }
      
      protected function onImgLoadComplete() : void
      {
         this._image.bitmapData = this.scaleBitmapData(Core.dataLib.getImgData(this.imgURL),this._scaleX,this._scaleY);
      }
      
      protected function scaleBitmapData(source:BitmapData, scaleX:Number, scaleY:Number) : BitmapData
      {
         if(scaleY == 1 && scaleX == 1)
         {
            return source;
         }
         scaleX = Math.abs(scaleX);
         scaleY = Math.abs(scaleY);
         var width:int = int(int(source.width * scaleX) || 1);
         var height:int = int(int(source.height * scaleY) || 1);
         var rs:BitmapData = new BitmapData(width,height,source.transparent,0);
         var matrix:Matrix = new Matrix();
         matrix.scale(scaleX,scaleY);
         rs.draw(source,matrix);
         return rs;
      }
   }
}

