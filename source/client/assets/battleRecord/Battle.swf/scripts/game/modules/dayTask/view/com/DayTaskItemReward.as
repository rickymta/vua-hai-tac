package game.modules.dayTask.view.com
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DayTaskItemReward extends UISprite
   {
      
      private var lblintegral:Label;
      
      private var lblName:Label;
      
      private var bg_canGet:DisplayObject;
      
      private var bg_notCanGet:UISkin;
      
      public var state:int;
      
      private var item:IBasicInterface;
      
      public function DayTaskItemReward()
      {
         super();
         this.bg_canGet = UIManager.getUISkin("select_mask");
         addChild(this.bg_canGet);
         this.bg_canGet.height = 17;
         this.bg_canGet.width = 90;
         this.lblintegral = new Label("",TextFormatLib.format_0xFFB932_12px);
         addChild(this.lblintegral);
         this.lblName = new Label("",TextFormatLib.format_0xFFB932_12px);
         addChild(this.lblName);
         this.lblName.x = this.lblintegral.x + 34;
         this.bg_canGet.x = this.lblName.x - 2;
         this.lblName.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
         this.lblName.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
      }
      
      public function selected(param1:DisplayObject) : void
      {
         param1.x = this.bg_canGet.x;
         param1.y = 0;
         addChildAt(param1,this.numChildren - 2);
      }
      
      public function show(param1:Object, param2:Boolean) : void
      {
         this.lblintegral.text = param1.integral;
         var _loc3_:Array = param1.reward.split("|");
         switch(int(_loc3_[0]))
         {
            case 0:
               this.lblName.textColor = 16777215;
               this.lblName.text = StringUtil.substitute("{0}" + Globalization.getString("Gl.44"),_loc3_[1]);
               break;
            case 1:
               this.lblName.textColor = 16759090;
               this.lblName.text = StringUtil.substitute("{0}" + Globalization.getString("Gl.43"),_loc3_[1]);
               break;
            case 2:
               this.item = ItemManager.getInstance().getItemTemplate(_loc3_[1]);
               this.lblName.text = this.item.name;
               this.lblName.textColor = ItemQualityInfo.getQualityColor(this.item.quality);
         }
         if(MainData.getInstance().dayTaskData.integral < param1.integral)
         {
            this.showState(2);
         }
         else if(param2)
         {
            this.showState(1);
         }
         else
         {
            this.showState(0);
         }
      }
      
      private function mouseOver(param1:Event) : void
      {
         if(!this.item)
         {
            return;
         }
         IconInfoMC.setContent(this.item,null);
         var _loc2_:Point = this.localToGlobal(new Point(this.lblName.x + this.lblName.width,this.lblName.y));
         IconInfoMC.show(_loc2_,this.lblName.width);
      }
      
      private function mouseOut(param1:Event) : void
      {
         if(!this.item)
         {
            return;
         }
         IconInfoMC.hide();
      }
      
      public function showState(param1:int) : void
      {
         this.state = param1;
         switch(param1)
         {
            case 0:
               this.bg_canGet.visible = true;
               break;
            case 1:
               this.bg_canGet.visible = false;
               break;
            case 2:
               this.bg_canGet.visible = false;
         }
      }
      
      override public function dispose() : void
      {
         this.mouseOut(null);
         super.dispose();
      }
   }
}

