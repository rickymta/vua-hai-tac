package game.modules.rideDecoration.view.component
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class EquipPositionItem extends Sprite
   {
      
      private var _icon:DragDecorationIcon;
      
      private var _levelLabel:Label;
      
      public function EquipPositionItem(param1:XML)
      {
         super();
         this._icon = new DragDecorationIcon(UIManager.getUISkin("decorationPosition" + param1.@id));
         this.addChild(this._icon);
         this._icon.positionId = int(param1.@id);
         this._icon.dealDropFun = this.dealDropHandler;
         var _loc2_:UISkin = UIManager.getUISkin("black_bg3");
         _loc2_.setSize(64,18);
         _loc2_.x = -8;
         _loc2_.y = 50;
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("state_strengthen");
         _loc3_.x = -4;
         _loc3_.y = 49;
         this.addChild(_loc3_);
         this._levelLabel = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._levelLabel.x = 18;
         this._levelLabel.y = 49;
         this.addChild(this._levelLabel);
      }
      
      private function dealDropHandler(param1:DragDecorationIcon, param2:DragDecorationIcon) : void
      {
         if(param1.positionId != param2.positionId)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("decotation.5"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(param1.id == param2.id)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("decotation.6"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_EQUIP_DECORATION,{
            "pos":param1.positionId,
            "id":param1.id
         });
      }
      
      public function get icon() : DragDecorationIcon
      {
         return this._icon;
      }
      
      public function get levelLabel() : Label
      {
         return this._levelLabel;
      }
   }
}

