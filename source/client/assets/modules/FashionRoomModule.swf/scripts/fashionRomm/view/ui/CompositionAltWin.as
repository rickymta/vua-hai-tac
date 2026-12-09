package fashionRomm.view.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CompositionAltWin extends PopUpWindow
   {
      
      public static const NAME:String = "CompositionAltWin";
      
      private var cancleBtn:Button;
      
      private var compositionBtn:Button;
      
      private var fashionStoneNumLb:Label;
      
      private var compositionLb:Label;
      
      private var itemNameLb:Label;
      
      private var curFashionId:int;
      
      private var tipSp:Sprite;
      
      private var needStoneNum:int;
      
      private var hasStoneNum:int;
      
      public function CompositionAltWin()
      {
         super(400,183);
         setTitleImageData(UIManager.getUISkin("fashionCompositionTitle").bitmapData);
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 10;
         _loc1_.y = 30;
         _loc1_.setSize(380,139);
         addChild(_loc1_);
         this.compositionBtn = new Button(Globalization.getString("Globalization.37"),TextFormatLib.format_0xffed89_12px,80);
         this.compositionBtn.x = 100;
         this.compositionBtn.y = 121;
         addChild(this.compositionBtn);
         this.cancleBtn = new Button(Globalization.getString("Globalization.38"),TextFormatLib.format_0xffed89_12px,80);
         this.cancleBtn.x = 200;
         this.cancleBtn.y = this.compositionBtn.y;
         addChild(this.cancleBtn);
         this.fashionStoneNumLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.fashionStoneNumLb.x = 45;
         this.fashionStoneNumLb.y = 85;
         addChild(this.fashionStoneNumLb);
         this.compositionLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.compositionLb.x = 45;
         this.compositionLb.y = 55;
         addChild(this.compositionLb);
         this.tipSp = new Sprite();
         this.itemNameLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.tipSp.x = 255;
         this.tipSp.y = this.compositionLb.y;
         this.tipSp.addChild(this.itemNameLb);
         addChild(this.tipSp);
         this.tipSp.addEventListener(MouseEvent.MOUSE_OVER,this.txtOverHandler);
         this.tipSp.addEventListener(MouseEvent.MOUSE_OUT,this.txtOutHandler);
         this.cancleBtn.addEventListener(MouseEvent.CLICK,this.cancelHandler);
         this.compositionBtn.addEventListener(MouseEvent.CLICK,this.compositionHandler);
      }
      
      private function cancelHandler(param1:MouseEvent) : void
      {
         PopUpCenter.removePopUp(CompositionAltWin.NAME);
      }
      
      private function compositionHandler(param1:MouseEvent) : void
      {
         if(this.hasStoneNum < this.needStoneNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("peakKingFight.20"),this.needStoneNum),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(MainData.getInstance().userData.gold_num < 100)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("peakKingFight.21"),100),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc2_:int = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         if(_loc2_ >= 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_FASHION_COMPOSITION,this.curFashionId);
            PopUpCenter.removePopUp(CompositionAltWin.NAME);
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("bag.81"),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      public function setFashionData(param1:Object) : void
      {
         var temp:IBasicInterface = null;
         var curWenLb:Label = null;
         var needFashionStoneNum:int = 0;
         var strengId:String = null;
         var returnArr:Array = null;
         var returnStr:String = null;
         var returnNumArr:Array = null;
         var needGoldNum:int = 0;
         var fashionObj:Object = param1;
         this.curFashionId = fashionObj._fashionID;
         temp = ItemManager.getInstance().getItemTemplate(this.curFashionId.toString());
         this.itemNameLb.textColor = ItemQualityInfo.getQualityColor(temp.quality);
         this.itemNameLb.htmlText = "<u>" + temp.name + "</u>" + "<font color=\'#ffed89\'>？</font>";
         curWenLb = new Label("？",TextFormatLib.format_0xffed89_12px);
         curWenLb.x = 305;
         curWenLb.y = 55;
         strengId = XmlManager.itemsConf.children().item.(@id == curFashionId).attribute("strengthId");
         returnArr = String(XmlManager.fashionStrength.children().(@id == strengId).attribute("returnNum")).split(",");
         returnStr = returnArr[0];
         returnNumArr = returnStr.split("|");
         needFashionStoneNum = int(returnNumArr[1]);
         this.needStoneNum = needFashionStoneNum;
         needGoldNum = 100;
         this.compositionLb.text = StringUtil.substitute(Globalization.getString("peakKingFight.6"),needFashionStoneNum,needGoldNum);
         this.hasStoneNum = MainData.getInstance().bagData.getNumItemByItemTemplate(120013);
         this.fashionStoneNumLb.htmlText = StringUtil.substitute(Globalization.getString("peakKingFight.19"),this.hasStoneNum);
      }
      
      private function txtOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:IBasicInterface = ItemManager.getInstance().getItemTemplate(this.curFashionId.toString());
         IconInfoMC.setContent(_loc2_,null,180,true);
         var _loc3_:Point = localToGlobal(new Point(this.tipSp.x + 60,this.tipSp.y));
         IconInfoMC.show(_loc3_,20);
      }
      
      private function txtOutHandler(param1:MouseEvent) : void
      {
         IconInfoMC.hide();
      }
   }
}

