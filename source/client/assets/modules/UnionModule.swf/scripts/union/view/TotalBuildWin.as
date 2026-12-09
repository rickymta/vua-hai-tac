package union.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import union.view.component.BuildItemLittleComp;
   import util.Globalization;
   
   public class TotalBuildWin extends PopUpWindow
   {
      
      public static const NAME:String = "UnionShopItemBuildWin";
      
      private var scrollPane:ScrollPane;
      
      private var contentSp:Sprite;
      
      public var buildArr:Array = [];
      
      private var buildBtn:Button;
      
      private var cancelBtn:Button;
      
      private var tipsLb:Label;
      
      public function TotalBuildWin()
      {
         super(350,315);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("unionShopItemBuildTitle").bitmapData,-15);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 11;
         _loc1_.y = 30;
         _loc1_.setSize(325,240);
         addChild(_loc1_);
         this.scrollPane = new ScrollPane(320,200);
         this.scrollPane.x = 5;
         this.scrollPane.y = 50;
         addChild(this.scrollPane);
         this.contentSp = new Sprite();
         this.contentSp.x = 20;
         this.contentSp.y = 5;
         this.scrollPane.addToPane(this.contentSp);
         this.addContainer();
         this.tipsLb = new Label("",TextFormatLib.format_0x00FF00_12px,null,false);
         this.tipsLb.x = 17;
         this.tipsLb.width = 310;
         this.tipsLb.y = _loc1_.y + 207;
         this.tipsLb.autoSize = "center";
         this.tipsLb.text = XmlManager.unionShopXml.guild_shop.attribute("item_ad");
         addChild(this.tipsLb);
         this.buildBtn = new Button(Globalization.getString("petSkillPill.5"),TextFormatLib.format_0xffb932_12px,70);
         this.buildBtn.x = 90;
         this.buildBtn.y = _loc1_.y + 247;
         addChild(this.buildBtn);
         this.cancelBtn = new Button(Globalization.getString("petSkillPill.6"),TextFormatLib.format_0xffb932_12px,70);
         this.cancelBtn.x = this.buildBtn.x + 100;
         this.cancelBtn.y = this.buildBtn.y;
         addChild(this.cancelBtn);
         this.buildBtn.addEventListener(MouseEvent.CLICK,this.buildHandler);
         this.cancelBtn.addEventListener(MouseEvent.CLICK,this.cancelHandler);
      }
      
      private function buildHandler(param1:MouseEvent) : void
      {
         var _loc4_:BuildItemLittleComp = null;
         var _loc5_:Object = null;
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < this.buildArr.length)
         {
            _loc4_ = BuildItemLittleComp(this.buildArr[_loc3_]);
            _loc5_ = new Object();
            if(_loc4_.buildNum != 0)
            {
               _loc5_.id = _loc4_.itemOneId;
               _loc5_.num = _loc4_.buildNum;
               _loc2_.push(_loc5_);
            }
            _loc3_++;
         }
         if(_loc2_.length == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("unionShop.40"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.TO_BUILD_UNIONSHOP_BYITEM,_loc2_);
      }
      
      private function cancelHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(TotalBuildWin.NAME))
         {
            PopUpCenter.removePopUp(TotalBuildWin.NAME);
         }
      }
      
      private function addContainer() : void
      {
         var littComp:BuildItemLittleComp = null;
         var tempId:int = 0;
         var itemNum:int = 0;
         var singlePrice:int = 0;
         var buildStr:String = XmlManager.unionShopXml.children()[0].attribute("item_contribute");
         var curIdArr:Array = buildStr.split("|");
         var i:int = 0;
         while(i < curIdArr.length)
         {
            littComp = new BuildItemLittleComp();
            tempId = int(curIdArr[i]);
            itemNum = int(MainData.getInstance().bagData.userBag.numItems(tempId));
            singlePrice = int(XmlManager.itemsConf.children().item.(@id == tempId).attribute("guild_contributions"));
            if(itemNum > 0)
            {
               littComp.setItemInfo(tempId,itemNum,singlePrice);
            }
            else
            {
               littComp.setItemInfo(tempId,0,singlePrice);
            }
            littComp.y = i * 60;
            this.contentSp.addChild(littComp);
            this.buildArr.push(littComp);
            i++;
         }
      }
      
      override public function dispose() : void
      {
         if(this.scrollPane)
         {
            this.scrollPane.dispose();
         }
         super.dispose();
      }
   }
}

