package game.modules.guide.view
{
   import flash.events.MouseEvent;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class GuideImageWin extends PopUpWindow
   {
      
      private var _guideID:int;
      
      private var _isArrow:Boolean;
      
      private var _isSend:Boolean;
      
      public function GuideImageWin(param1:Object)
      {
         var xml:XML;
         var icon:GuideIcon = null;
         var subBtn:Button = null;
         var guideobj:Object = param1;
         this._guideID = guideobj[0];
         this._isArrow = guideobj[1];
         if(guideobj[2] != undefined || guideobj[2] != null)
         {
            this._isSend = guideobj[2];
         }
         else
         {
            this._isSend = false;
         }
         xml = XmlManager.guideXMl.guide.(@id == _guideID)[0];
         super(int(xml.@width) + 20,int(xml.@height) + 85,UIManager.getUISkin("win_guide"));
         this.title = Globalization.getString("guide.5");
         this.isLive = false;
         this.closeBtnVisible = false;
         icon = new GuideIcon();
         icon.setData(UrlManager.getGuideImg(this._guideID));
         icon.setSize(xml.@width,xml.@height);
         icon.x = 5;
         pane.addChild(icon);
         subBtn = new Button(Globalization.getString("guide.6"),null,80,UIManager.getMultiUISkin("button_big"));
         subBtn.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         subBtn.x = (this.width - subBtn.width) / 2;
         subBtn.y = int(xml.@height) + 10;
         pane.addChild(subBtn);
         this.closeHander = this.closeHandler;
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      private function closeHandler() : void
      {
         if(!this._isSend)
         {
            AppFacade.instance.sendNotification(NoticeConst.OPENSTEP_PLAY,{
               "stepid":this._guideID,
               "isArrow":this._isArrow
            });
         }
         if(this._guideID == OpenSwitchEnum.step55)
         {
            AppFacade.instance.sendNotification(NoticeConst.GUIDE_SHOWARROW,OpenSwitchEnum.step55);
         }
      }
   }
}

