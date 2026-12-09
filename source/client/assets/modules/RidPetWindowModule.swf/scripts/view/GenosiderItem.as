package view
{
   import game.data.MainData;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class GenosiderItem extends UISprite
   {
      
      public var listBtn:Button;
      
      public var listTxt:Label;
      
      public var xmlInfo:XML;
      
      public function GenosiderItem()
      {
         super();
         this.listBtn = new Button("",TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("button_prize"));
         this.listBtn.y = 10;
         addChild(this.listBtn);
         this.listTxt = new Label("11111",TextFormatLib.format_0xFFB932_14px_songti);
         this.listTxt.x = 12;
         this.listTxt.y = 20;
         this.listTxt.mouseEnabled = false;
         this.listTxt.autoSize = "center";
         this.listTxt.width = 106;
         addChild(this.listTxt);
      }
      
      public function setData(param1:XML) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         this.xmlInfo = param1;
         if(param1)
         {
            _loc2_ = [];
            _loc3_ = 0;
            _loc2_ = String(param1.@mounts).split("|");
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc5_ = MainData.getInstance().rideHouseData.ridids;
               if(_loc5_.indexOf(int(_loc2_[_loc4_])) != -1)
               {
                  _loc3_++;
               }
               _loc4_++;
            }
            this.listTxt.text = String(param1.@name) + "(" + _loc3_ + "/" + _loc2_.length + ")";
         }
         else
         {
            this.listTxt.text = "??????";
         }
      }
   }
}

