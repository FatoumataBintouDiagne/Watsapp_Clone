import 'package: flutter/material.dart';
class CustomButton extends StatelessWidget {
    final String text;
    final VoidCallBack onPressed;
    final bool outlined;

    const CustomButton({
        key? key,
        required this.text,
        required this.onPressed,
        this.outlined=false,
    }):super(key: key);

    @override
    Widget build(BuildContext context){
        if(outlined){
            return OutlinedButton(
                onPressed: onPressed,
                style: OutlinedButton.styleForm(
                    minimumSize:Size(double.infinity, 50),
                    side: BorderSide(color: Colors.white, width:2),
                    shape: RoundedRectangleBorder(borderRadius: borderRadius.circular(25)),
                ),
                child: Text(text, style:TextStyle(fontSize:18, color:colors.white)),
            );
        }else{
        return ElevateButton(
            onPressed: onPressed,
            style: ElevateButton.styleForm(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: Colors.white,
                foregroundColor: Colors.green,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
         ),
         child: Text(text, style: TextStyle(fontSize: 18)),
        );
    }

  }
    
}