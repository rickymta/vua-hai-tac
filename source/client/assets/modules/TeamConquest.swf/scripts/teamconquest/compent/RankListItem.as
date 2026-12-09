package teamconquest.compent
{
   import flash.display.DisplayObject;
   import flash.text.TextFormat;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class RankListItem extends ItemRender
   {
      
      private var label1:Label;
      
      private var label2:Label;
      
      private var label3:Label;
      
      public function RankListItem()
      {
         var _loc1_:DisplayObject = null;
         super();
         addChild(this.label1 = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.label1.x = 5;
         this.label1.y = 0;
         addChild(this.label2 = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.label2.x = 30;
         this.label2.y = 0;
         addChild(this.label3 = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.label3.x = 130;
         this.label1.y = 0;
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var _loc3_:TextFormat = null;
         super.setData(param1,param2);
         if(param1.place == 1)
         {
            _loc3_ = new TextFormat("Verdana",12,16711680);
         }
         else if(param1.place == 2)
         {
            _loc3_ = new TextFormat("Verdana",12,43263);
         }
         else if(param1.place == 3)
         {
            _loc3_ = new TextFormat("Verdana",12,16759090);
         }
         else
         {
            _loc3_ = new TextFormat("Verdana",12,16777215);
         }
         this.setToolTip(param1.severName);
         this.label1.defaultTextFormat = this.label2.defaultTextFormat = this.label3.defaultTextFormat = _loc3_;
         this.label1.text = StringUtil.substitute("{0}.",param1.place);
         this.label2.text = param1.team_name;
         this.label3.text = StringUtil.substitute(Globalization.getString("TeamConquest.4"),param1.score);
      }
   }
}

