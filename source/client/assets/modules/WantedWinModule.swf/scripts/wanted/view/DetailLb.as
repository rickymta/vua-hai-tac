package wanted.view
{
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class DetailLb extends UISprite
   {
      
      public var detailNameLb:Label;
      
      public var detailValueLb:Label;
      
      public var curValueLb:Label;
      
      public var maxValueLb:Label;
      
      private var line:UISkin;
      
      public function DetailLb()
      {
         super();
         this.line = UIManager.getUISkin("split_line");
         this.line.width = 310;
         this.line.y = 18;
         addChild(this.line);
         this.init();
      }
      
      private function init() : void
      {
         var _loc1_:UISkin = null;
         this.detailNameLb = new Label("",TextFormatLib.format_0xFFB932_12px_center);
         this.detailNameLb.x = 5;
         this.detailNameLb.y = 0;
         addChild(this.detailNameLb);
         _loc1_ = UIManager.getUISkin("split_vertical");
         _loc1_.height = 20;
         _loc1_.x = this.detailNameLb.x + 110;
         _loc1_.y = this.detailNameLb.y - 3;
         addChild(_loc1_);
         this.detailValueLb = new Label("",TextFormatLib.format_0x00FF00_12px_center);
         this.detailValueLb.x = 138;
         this.detailValueLb.y = this.detailNameLb.y;
         addChild(this.detailValueLb);
         _loc1_ = UIManager.getUISkin("split_vertical");
         _loc1_.height = 20;
         _loc1_.x = this.detailNameLb.x + 175;
         _loc1_.y = this.detailNameLb.y - 3;
         addChild(_loc1_);
         this.curValueLb = new Label("",TextFormatLib.format_0x00FF00_12px_center);
         this.curValueLb.x = this.detailValueLb.x + 55 + 7;
         this.curValueLb.y = this.detailNameLb.y;
         addChild(this.curValueLb);
         this.maxValueLb = new Label("",TextFormatLib.format_0x00FF00_12px_center);
         this.maxValueLb.x = this.curValueLb.x + this.curValueLb.width + 2;
         this.maxValueLb.y = this.detailNameLb.y;
         addChild(this.maxValueLb);
      }
      
      public function updataDetailLb(param1:int, param2:Object) : void
      {
         var nameStr:String = null;
         var scorStr:String = null;
         var curScoreArr:Array = null;
         var curDetailValue:String = null;
         var curMaxValue:int = 0;
         var indexId:int = param1;
         var obj:Object = param2;
         nameStr = XmlManager.wantedListXml.children().(@id == indexId).attribute("operation");
         scorStr = XmlManager.wantedListXml.children().(@id == indexId).attribute("score");
         curScoreArr = scorStr.split("|");
         curDetailValue = curScoreArr[0];
         curMaxValue = int(curScoreArr[1]);
         this.detailNameLb.text = nameStr;
         this.detailValueLb.text = curDetailValue;
         if(obj != null)
         {
            this.curValueLb.text = obj[indexId];
         }
         this.maxValueLb.text = "/" + curMaxValue;
         this.maxValueLb.x = this.curValueLb.x + this.curValueLb.width;
      }
   }
}

