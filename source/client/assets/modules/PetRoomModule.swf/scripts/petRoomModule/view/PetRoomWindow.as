package petRoomModule.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import petRoomModule.mediator.PetRoomMediator;
   import petRoomModule.view.ui.CopetRoomHelpWindow;
   import petRoomModule.view.ui.PetAddPropertySp;
   import petRoomModule.view.ui.PetExchangeGp;
   import petRoomModule.view.ui.PetRoomHelpWindow;
   import util.Globalization;
   
   public class PetRoomWindow extends PopUpWindow
   {
      
      public var tab:TabPane;
      
      private var groupBg:UISkin;
      
      public var _petListGroup:PetListGroup;
      
      public var _petShowGroup:PetShowGroup;
      
      public var _petAddInfoG:PetAddInfoWindow;
      
      public var infoBg:UISkin;
      
      public var infoTitLb:Label;
      
      public var propertyValueSp:PetAddPropertySp;
      
      public var petExhangeGp:PetExchangeGp;
      
      private var centerBg:UISkin;
      
      private var txtBg:UISkin;
      
      private var txtLb:Label;
      
      public var hasPetNumTxt:Label;
      
      private var helpBtn:Button;
      
      private var helpWin:PetRoomHelpWindow;
      
      private var groupCopetBg:UISkin;
      
      private var centerCopetBg:UISkin;
      
      private var txtCopetBg:UISkin;
      
      private var txtCopetLb:Label;
      
      public var hasCopetNumTxt:Label;
      
      public var copetListGroup:CopetListGroup;
      
      public var copetShowGroup:CopetShowGroup;
      
      public var copetpropertyValueSp:CopetAddPropertySp;
      
      public var copetExhangeGp:CopetExchangeGp;
      
      public function PetRoomWindow(param1:int = 865, param2:int = 555, param3:UISkin = null, param4:Boolean = true)
      {
         super(param1,param2,param3,param4);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("petRoomTitle").bitmapData,-15);
         var _loc5_:UISkin = UIManager.getUISkin("tab_bg");
         addChild(_loc5_);
         this.tab = new TabPane([Globalization.getString("copetRoom.11"),Globalization.getString("copetRoom.12")],0,75,20);
         this.tab.Gap = 0;
         this.tab.x = 17;
         this.tab.y = 50;
         addChild(this.tab);
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         _loc5_.setSize(310,this.tab.height);
         _loc5_.x = 3;
         _loc5_.y = 25;
         this.init();
         this.copetInit();
         AppFacade.instance.registerMediator(new PetRoomMediator(this));
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(this.tab.selectedIndex == 1)
         {
            if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step55))
            {
               this.tab.selectedIndex = 0;
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("copetRoom.13"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
         }
      }
      
      private function init() : void
      {
         this.groupBg = UIManager.getUISkin("group_bg");
         this.groupBg.width = 540;
         this.groupBg.height = 440;
         this.groupBg.x = 143;
         this.groupBg.y = 10;
         this.tab.addToTab(this.groupBg,0);
         this.centerBg = UIManager.getUISkin("centerBg");
         this.centerBg.x = 148;
         this.centerBg.y = 45;
         this.tab.addToTab(this.centerBg,0);
         this.txtBg = UIManager.getUISkin("text_bg");
         this.txtBg.setSize(520,30);
         this.txtBg.x = 163;
         this.txtBg.y = 465;
         this.tab.addToTab(this.txtBg,0);
         this.txtLb = new Label("",TextFormatLib.format_0xffed98_12px);
         this.txtLb.setText(Globalization.getString("petRoom.1"));
         this.txtLb.x = 233;
         this.txtLb.y = 470;
         this.tab.addToTab(this.txtLb,0);
         this.hasPetNumTxt = new Label("",TextFormatLib.format_0xFFB932_14px_songti);
         this.hasPetNumTxt.setText(Globalization.getString("petRoom.2"));
         this.hasPetNumTxt.x = 158;
         this.hasPetNumTxt.y = 20;
         this.tab.addToTab(this.hasPetNumTxt,0);
         this._petListGroup = new PetListGroup();
         this._petListGroup.x = -7;
         this._petListGroup.y = 10;
         this.tab.addToTab(this._petListGroup,0);
         this._petShowGroup = new PetShowGroup();
         this._petShowGroup.x = this._petListGroup.x + this._petListGroup.width;
         this._petShowGroup.y = this._petListGroup.y;
         this.tab.addToTab(this._petShowGroup,0);
         this.propertyValueSp = new PetAddPropertySp();
         this.propertyValueSp.x = this._petShowGroup.x + 546;
         this.propertyValueSp.y = this._petListGroup.y - 5;
         this.tab.addToTab(this.propertyValueSp,0);
         this.petExhangeGp = new PetExchangeGp();
         this.petExhangeGp.x = this.propertyValueSp.x;
         this.petExhangeGp.y = this.propertyValueSp.y;
         this.tab.addToTab(this.petExhangeGp,0);
         this.petExhangeGp.visible = false;
         this.helpBtn = new Button("",null,120,UIManager.getMultiUISkin("soul_Help_button"));
         this.tab.addToTab(this.helpBtn,0);
         this.helpBtn.x = 73;
         this.helpBtn.y = 350;
         this.helpBtn.addEventListener(MouseEvent.CLICK,this.clickHandler);
      }
      
      private function copetInit() : void
      {
         this.groupCopetBg = UIManager.getUISkin("group_bg");
         this.groupCopetBg.width = 540;
         this.groupCopetBg.height = 440;
         this.groupCopetBg.x = 143;
         this.groupCopetBg.y = 10;
         this.tab.addToTab(this.groupCopetBg,1);
         this.centerCopetBg = UIManager.getUISkin("centerBg");
         this.centerCopetBg.x = 148;
         this.centerCopetBg.y = 45;
         this.tab.addToTab(this.centerCopetBg,1);
         this.txtCopetBg = UIManager.getUISkin("text_bg");
         this.txtCopetBg.setSize(520,30);
         this.txtCopetBg.x = 163;
         this.txtCopetBg.y = 465;
         this.tab.addToTab(this.txtCopetBg,1);
         this.txtCopetLb = new Label("",TextFormatLib.format_0xffed98_12px);
         this.txtCopetLb.setText(Globalization.getString("petRoom.1"));
         this.txtCopetLb.x = 233;
         this.txtCopetLb.y = 470;
         this.tab.addToTab(this.txtCopetLb,1);
         this.hasCopetNumTxt = new Label("",TextFormatLib.format_0xFFB932_14px_songti);
         this.hasCopetNumTxt.setText(Globalization.getString("copetRoom.1"));
         this.hasCopetNumTxt.x = 158;
         this.hasCopetNumTxt.y = 20;
         this.tab.addToTab(this.hasCopetNumTxt,1);
         this.copetListGroup = new CopetListGroup();
         this.copetListGroup.x = -7;
         this.copetListGroup.y = 10;
         this.tab.addToTab(this.copetListGroup,1);
         this.copetShowGroup = new CopetShowGroup();
         this.copetShowGroup.x = this.copetListGroup.x + this.copetListGroup.width;
         this.copetShowGroup.y = this.copetListGroup.y;
         this.tab.addToTab(this.copetShowGroup,1);
         this.copetpropertyValueSp = new CopetAddPropertySp();
         this.copetpropertyValueSp.x = this.copetShowGroup.x + 546;
         this.copetpropertyValueSp.y = this.copetShowGroup.y - 5;
         this.tab.addToTab(this.copetpropertyValueSp,1);
         this.copetExhangeGp = new CopetExchangeGp();
         this.copetExhangeGp.x = this.copetpropertyValueSp.x;
         this.copetExhangeGp.y = this.copetpropertyValueSp.y;
         this.tab.addToTab(this.copetExhangeGp,1);
         this.petExhangeGp.visible = false;
         this.helpBtn = new Button("",null,120,UIManager.getMultiUISkin("soul_Help_button"));
         this.tab.addToTab(this.helpBtn,1);
         this.helpBtn.x = 73;
         this.helpBtn.y = 350;
         this.helpBtn.addEventListener(MouseEvent.CLICK,this.copetClickHandler);
      }
      
      private function copetClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:CopetRoomHelpWindow = new CopetRoomHelpWindow();
         PopUpCenter.addPopUp(CopetRoomHelpWindow.NAME,_loc2_,true,true);
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         this.helpWin = new PetRoomHelpWindow();
         PopUpCenter.addPopUp(PetRoomHelpWindow.NAME,this.helpWin,true,true);
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PetRoomMediator.NAME);
      }
   }
}

